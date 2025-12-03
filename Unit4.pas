unit Unit4;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Winapi.WebView2, Winapi.ActiveX, Vcl.Edge
  //有了这两个单元文件，则使用 EdgeBrowser时无需带着 WebView2Loader.dll 这个文件到处跑了，哈哈牛逼
  ,DRTWIN.WebView2Loader ,DRTVCL.WV2Loader, Vcl.StdCtrls
  ;

type
  TForm4 = class(TForm)
    EdgeBrowser1: TEdgeBrowser;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Memo1: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation
uses MyUtilsHttpClient;

{$R *.dfm}

procedure TForm4.Button1Click(Sender: TObject);
var
  loadJS:TStrings;
  vJsCode:string;
begin

 vJsCode:='((document)=>{'+slinebreak
          +'document.onmousemove= e=>{'+slinebreak
         // +'  e.target.style.border="2px solid #6200EE"'+slinebreak
        //  +'  e.target.style.backgroundColor="#E6E6FA";'+slinebreak

          +'  if((null!=e.target.id)&&(""!=e.target.id)){'+slinebreak  //针对有ID的元素
         // +'    alert(e.target.outerHTML);'+slinebreak
          +'  e.target.style.border="2px solid #6200EE"'+slinebreak
          +'  e.target.style.backgroundColor="#E6E6FA";'+slinebreak
          +'    try { window.chrome.webview.postMessage("[:CUR_NODE:]"+e.target.outerHTML);} catch(e){alert("【webview.postMessage】:"+e);} return ; '+slinebreak
          +'  }'+slinebreak

          +'  if((null!=e.target.className)&&(""!=e.target.className)){'+slinebreak  //针对有Class的元素
         // +'    alert(e.target.outerHTML);'+slinebreak
           +'  e.target.style.border="2px solid #6200EE"'+slinebreak
          +'  e.target.style.backgroundColor="#E6E6FA";'+slinebreak
          +'    try { window.chrome.webview.postMessage("[:CUR_NODE:]"+e.target.outerHTML);} catch(e){alert("【webview.postMessage】:"+e);} return ;'+slinebreak
          +'  }'+slinebreak

          +'  if(("H1"==e.target.tagName)||("H2"==e.target.tagName)||("H3"==e.target.tagName)){'+slinebreak  //针对有Class的元素
         // +'    alert(e.target.outerHTML);'+slinebreak
          +'  e.target.style.border="2px solid #6200EE"'+slinebreak
          +'  e.target.style.backgroundColor="#E6E6FA";'+slinebreak
          +'    try { window.chrome.webview.postMessage("[:CUR_NODE:]"+e.target.outerHTML);} catch(e){alert("【webview.postMessage】:"+e);} return ;'+slinebreak
          +'  }'+slinebreak

          +' window.chrome.webview.postMessage("[:CLEAR_LIST:]");'+slinebreak


          +'} '+slinebreak
          +'document.onmouseout= e=>{'+slinebreak
          +'  e.target.style.border="0px solid #6200EE"'+slinebreak
          +'  e.target.style.backgroundColor="#ffffff";'+slinebreak
          +'}'+slinebreak
          +'})(document);' ;


 loadJS:=TStringList.Create;
 loadJS.LoadFromFile('selector.dll');

 EdgeBrowser1.ExecuteScript(trim(loadJS.Text).Replace('gHaveOffset=true','gHaveOffset=false'));

 freeandnil(loadJS);
end;

procedure TForm4.Button2Click(Sender: TObject);
begin
// https://www.scdaily.cn/
//https://static.nfnews.com/content/202507/21/c11532768.html
EdgeBrowser1.Navigate('https://static.nfnews.com/content/202507/21/c11532768.html');
end;

procedure TForm4.Button3Click(Sender: TObject);
var
 htmllist:TStringList;
begin
//https://static.nfnews.com/content/202507/21/c11534127.html
//https://sichuan.scol.com.cn/ggxw/202507/83087708.html

{
htmllist:=TStringList.Create;
htmllist.DefaultEncoding:=TEncoding.UTF8;
MyUtilsHttpClient.HttpGetText('https://sichuan.scol.com.cn/ggxw/202507/83087708.html',htmllist);
memo1.Text:=htmllist.Text;
freeandnil(htmllist);
}

Memo1.Text:= MyUtilsHttpClient.TMyDownloadURL.HttpGetString('https://sichuan.scol.com.cn/ggxw/202507/83087708.html');
end;

end.
