Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797610596;
	b=nB+uhqIIXMOR+bdP34bkbvIZjZMYKIAjr9BfC3iIKmMAi3lBRwacmgyUwunxsKNJedXA
	 S8CtUIV8286cmBURePEC0xAmRtwnEn58wpzVfusaW6Ty3aP/xuCOsarvoIBN/9ZF1rs8k
	 5jybQKLem8r7YLkuS3+/npWluYJP/cdi2ZZXe1owhAayKWiwa6Ht8c1kM4rky1L0GtoH7
	 CIpqJnkGRFUVJzRGoFpIdHqRZdw3/asWPVvKdXiarDIfe2ET0puPA1cTMYXno1td0ohFQ
	 gG3rL6sRzVY/5YuvU8iIfHyuCxxWlwFYSa9vgwJyGep+ktcMNIKdGib4qGTYp5PhsmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=Otc636QDIOA43klln/XN1Xf/62fTtfyMxPisyamrEBLgaL7pq4VSBTO77u7vjXSo0qZs
	 tGatGf08NrT3iJ+dZd7Ef4GF3VZKpYPq/t1izH8rXZavNG7CrVfPh95XOyIS7an7OCAy6
	 OPEldbVO55+XYqhdqcOMK/5xIt4KVjdvOQAE0wYAAkTBB2nZpLuL1UMfH0Q5y6vOwt/oK
	 blWaX7GdkXeX10qZHJjXmhh7lMYTxWAYN204hft/qn8TQreq/t7SF++blWy3QB43SXsHY
	 9uJK6MakxdYXV/nt3ZmsLmheyU3f8fJvIm98f7vt75WQA89h4sL1+DYKYGmFZoe/CmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd;
	arc=fail smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2098606A334
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2098606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-923f3cc84f5so14254956d6.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=SAhYp/KpbF4RpIhE01gWha8h8owCiV7s9sVABa3Fc2uO1kxhymY4gWtVJCuXFz51uy
         wtXlT402lBSYVdcuCP+eE6Ji9GYrVC3q6i6tM6f1Oe9ifzr8w9dGc7cr/OwsSraLn59T
         IdXC8jNihFtt+tEYgzkWZTqThHW70FQhyaI9pZwDuwp3AZ86ZsYOeW0fkhbY/ApB7HAy
         kDKXwZusjk8jT4SAC0pbNqdQtf9C15s2kXnk8B3RZsDCqsLpZiOvVHsUECB9tS3qLHoq
         ZzVtj0D5iHS+aAS6EeE+0KDVOUf+s5qN9YaoFy4/8bpGoLisIO6LI8hM4Yt8HJDXJec9
         utGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=yUhkBHQ2cGSFJGxib54t1GatNY4t89Ptond5EUnmbEA=;
        b=gAWbPpuJyizXSx+ouLMEbAhX3bkUs0mwuW00TXbgW64hcBDW9Jr7xpAge1orhZ+u1/
         x6QBhStX44LV+8ympxDjgtgTgpxRVGtk6fyu1DKpjOopU/ayO5pvXVmP2dlm+65hqtYZ
         7bnTgjQFYK7KaeKtAs/SojNsdT5hdEolIDha/Kk0sObT3usehP0tspw2zBGH6CVxi4cJ
         +ahSLnp++F+IxIEvSxNJCqHxoRXjD8UXWpReFqQB9CIk/8qw6w7RZyRPdqCD8+y1itHh
         Ph6eEq6AjZvhP9+YIRVnPCBal/smaLnovAsaxDQNedxfxfMeFsENZAYMgb8vC66o7xRn
         0kWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=ob0xJXKddpMMPOAF2wx17xsS0XgvVefI7a8y+PrqvkkrbXK2jsPT21GSZo69tvNaMO
         333a48Tac7QYKnOnY0XY89KvJaYxjr8NQdCyLlxvHsuWtsHMtZmGB6ClACXm8aY9Izpr
         8jTf6XLDShGTyFGB/Q08XtFxmeqtLriR1qUKQnE1Nnjhib+te/WXjgaV6rbb/FXwS2s5
         2j3tbWQFPUnju5XiMQl04tgdALtmPFfpNp1uN8PCx+wiKlPqGFnweovvYeThc9rlRAm5
         A5mVPnJHIiSgesqoopwGzYD4R25nkonfDdR2pYgQd+F/MusvOlKCc48XLEwg+q/Rl5n+
         jjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=GoN70n7T01qPXahGmL/EEKQ3V2qCUnLjZb3XCitBS/c5Csa2DHwP/lsDDNyleKdED4
         vZ+HmmkFXQWmvInOmG3wv+inO5+Ry43ZjHpPoXtr+sfVYX2lBwxkfjlV/1wbFRDQd9MM
         c2RV6H8A+qBHBLuUKK/MoUe1g70d9y1Pb8hSmmaf1du5QRdNpMpT3P5BjGCYWvNDhGkq
         Bgjcmuy1/Q8bQDFvY0+rB6Y2A1+Bk2PKIdyenOXNqpCcbhVdocnG8JYrsETPg612zxZJ
         Vp1IuIurzup99Fsu7cGO1UKNFj2il0mVrnMIqC8k/dXZICmWg00FGnciSEoy+vPZUt8p
         2neg==
X-Forwarded-Encrypted: i=1; AL+hErFR24AG/9SvZhdSoXHrxDpwKT+xd8RzocK8uWpsRc4YZIAdyftWJDu75ylJUI362lENU4EmZvAn0Hj0tLOg@vger.kernel.org
X-Gm-Message-State: AB4q+uF8FGuvWHaSXSOySh2BYB81PuNMLJIqtbEcKeDv5LLq7178+asX
	pe+fbAz9OA7dzdmVCaeLcuQo3dIAfuuu15rkNAxnMkyR8ndYC3am0ukjPE+xjIKYr1YfqHnjWYE
	AyMOvos3tOqscN3XYlpzzdURjVq813n4VztnxJpSm
X-Gm-Gg: AZFdTZexYWTX0i19VGJEprkgjkxUpRqQ5ZImH6cjIHVgpVEtEODX3mJsRd2krgXkdhL
	OxFhqYeqrlSd2lL1cNoocirMnOE5vpKepxVUcJgKXvhpdunhbUMjQgglcLaobsv91c4txLJL6ea
	OKyVFC5NvGCKs4xNCMOYafj51aGlELScRlJJeMdN2x8wR09cSN7R84KX76x7154ZCPqmYinApEp
	dfNICi5thNLNt63QE182FShx9ivvlg762NLM7R1CV2EQBf25UbixHXpjRRFjD2HWFCM1V+lZQDK
	+5zI+/wHuVCNUzrS8gX8lrHtN0nHAwa78S78EaL7IQGZyolnCz50Nn3KRV0TMTUFWr21jkwCmRU
	DINv6cGiC/T2tZ96vAbsfiVA9iVwX4eC1LTGXt/n6rD5QrvnvvO3BUy8aYO07aOD2NpnWj5gdCa
	GT
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
