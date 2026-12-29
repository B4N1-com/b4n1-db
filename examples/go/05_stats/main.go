package main
import ("fmt";"os";"os/exec")
func main(){
  bin:="/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
  tmp,err:=os.MkdirTemp("","ex-"); if err!=nil{fmt.Fprintln(os.Stderr,err);os.Exit(1)}
  defer os.RemoveAll(tmp)
  out,err:=exec.Command(bin,"--db",tmp,"stats").CombinedOutput()
  if err!=nil{fmt.Fprintln(os.Stderr,err,string(out));os.Exit(1)}
  fmt.Print(string(out)[:min(len(string(out)),200)])
  fmt.Println("\nOK")
}
func min(a,b int)int{if a<b{return a};return b}
