// ------------------ Cadastro ------------------
const formCadastro = document.getElementById('formCadastro');

if(formCadastro){
    formCadastro.addEventListener('submit', function(e){
        e.preventDefault();

        const nome = document.getElementById('nome').value;
        const email = document.getElementById('email').value;
        const senha = document.getElementById('senha').value;
        const confirmar = document.getElementById('confirmar_senha').value;

        if(senha !== confirmar){
            alert('As senhas não coincidem!');
            return;
        }

        localStorage.setItem(email, JSON.stringify({ nome, email, senha }));
        alert('Cadastro realizado com sucesso!');
        window.location.href = 'login.html';
    });
}

// ------------------ Login ------------------
const formLogin = document.getElementById('formLogin');

if(formLogin){
    formLogin.addEventListener('submit', function(e){
        e.preventDefault();

        const email = document.getElementById('loginEmail').value;
        const senha = document.getElementById('loginSenha').value;

        const usuario = JSON.parse(localStorage.getItem(email));

        if(usuario && usuario.senha === senha){
            alert(`Bem-vindo(a), ${usuario.nome}!`);
            window.location.href = 'dashboard.html';
        } else {
            alert('Email ou senha incorretos!');
        }
    });
}