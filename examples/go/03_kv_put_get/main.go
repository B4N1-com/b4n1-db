package main
import ("fmt";"os";"os/exec")
func main(){
  bin:="/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
  tmp,err:=os.MkdirTemp("","ex-"); if err!=nil{fmt.Fprintln(os.Stderr,err);os.Exit(1)}
  defer os.RemoveAll(tmp)
  if out,e:=exec.Command(bin,"--db",tmp,"kv","put","key1","value1").CombinedOutput(); e!=nil{fmt.Fprintln(os.Stderr,e,string(out));os.Exit(1)}
  out,err:=exec.Command(bin,"--db",tmp,"kv","get","key1").CombinedOutput()
  if err!=nil{fmt.Fprintln(os.Stderr,err,string(out));os.Exit(1)}
  fmt.Print(string(out))
  fmt.Println("OK")
}
