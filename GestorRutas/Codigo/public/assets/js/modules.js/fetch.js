/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @author jose.inestroza@unah.edu.hn
  @version v0.3.0
  @date 20/11/26
 */

const conseguirDatos = async (url) => {
    try {
        const peticionDatos = await fetch(url);
        if(peticionDatos.ok){
            const datos = await peticionDatos.json();
            return datos;
        }else{
            throw new Error(`No se puede realizar la peticion de los datos. ${peticionDatos.status}`);
        }
    }catch(error){
        console.error(error.message);
        return false;
    }
}

export {
    conseguirDatos
}