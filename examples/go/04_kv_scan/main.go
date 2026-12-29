package main
import ("fmt";"os";"os/exec")
func main(){
  bin:="/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
  tmp,err:=os.MkdirTemp("","ex-"); if err!=nil{fmt.Fprintln(os.Stderr,err);os.Exit(1)}
  defer os.RemoveAll(tmp)
  exec.Command(bin,"--db",tmp,"kv","put","a","1").Run()
  exec.Command(bin,"--db",tmp,"kv","put","b","2").Run()
  out,err:=exec.Command(bin,"--db",tmp,"kv","scan","").CombinedOutput()
  if err!=nil{fmt.Fprintln(os.Stderr,err,string(out));os.Exit(1)}
  fmt.Print(string(out))
  fmt.Println("OK")
}
