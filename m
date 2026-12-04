Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796414381;
	b=fLtiiEgpg1CZgyQ0yQ8ggscXuyYHZgZ0Rn7jkmxY8Cl+3BDiBShc94XWMyaZ1UMwe3lp
	 OoVtn4jZGBQNXRe6efUxo/034Eyw7VXkzueFk3pjrtbZ4wMCa7FGzf2/pUg+hrTvYZw6s
	 RtrYe/REyOZwe1kAtFLnx8Z9P4UhtJnC6jv8mJfEmj1xwHS5PIBspPDNrqpnM2Xc0UFVp
	 V1mVkUoujUcroaiWt+JbxgarSy7SyWaEwW5dBE3o5XB0PINrfTroH3SqEGZSjwqFZDjLT
	 AeM+VRAeT38oHR3d/7OwmQWY3yw3GRXcNscro9/JZWpSbJXkv/FTWBvviceoTcvlWoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
	b=FMOGMkESYEmzYoPRKfhoOpMCQOGt2S8F0xQx0om271+/ZzwhbFGz6hFVX+KWeTrIQqyS
	 OAnmYhES5w8lpXnAvWHYwEUMGx9WruUYOiJEoPeWn2i22v06Dmcif7Z1MU8Ja3u9m/gMF
	 GaqccrKOGpfSKY048bzsK1Ypm1cpJEImTBZY3hArpDjCA3R50wBSMKi+ppYCWENVixfyE
	 mfKdFAtUxFR9hkZCqj0XWFSoQ05h73tlpJLsQ+NB0TSSZW3VnnCsecJzExH1mZy9e0iiI
	 MvGwu+PqITWj6px7nvM8KOTeffqdxfcnNRyxNHc89IKo3isCQ8SJHbZmywg2uf/WN3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHacypC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB71606A68E
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 19:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB71606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHacypC
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b595601695so14211707b3.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 11:59:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796414380; cv=none;
        d=google.com; s=arc-20260327;
        b=d8XfuVikdbGX3eHIju26WzX8CUf/hViNW9mWTtVoE3uxoR4UDAsyWgX0SqxdeWL8ny
         SqdRDLFlbRMzEQkNotfdnPRzNnluerqH/18r90vPkVD+6ZA1cVP0xqBV0IFG2OtlBxDB
         ySBNxaZ+0ZnCnkdhqHCxkOT1axJuBvYt8YxTZvJ84tE/b+Zomv3yitHOqcehJc4BcqmL
         FFCxoD8WdSUwzGUbbIopa0snPYpK8ICN8pR0j5e6YUk67LEmWg5RimsckWFKULdbKEu9
         F5agJBTHZc3/SCE805jcYS7luNj2PRgA8hlH9ckhBCXHUH+raEVC2Te8Py1hjq5Nhve2
         Cw1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        fh=fmTHwRa9FYgQtIBWhzA73sobObSxY1+DuiraAg4kePQ=;
        b=qRNRY/EbCWieVX1LB749V+5cJD5jsy9hKqNqiTpDJ9Ea+k6UlXalClN0cjA8FyDfw7
         Q+SU1JdC4FjBbWTqJNW3NfDe4Enf9GdXN8txG7IvnxhgL/bA2IzKHtz1pRHMyz7W4Np4
         PLB9eV2R9HBG1tLqpaVFB/Uj81zNoOPHUOxkiSYgombxZ0/0m80YU5cau86hCeMgZUTu
         q456nfShLQU2eY+CxCBnEyu78J3OUFCtl+HZyWQAzEvW8zMbxNJ67oUPcPsn3W+KY63O
         QprAutu0AtOHQU+Qr+Xn7/uUXbL2WffT5B1d8ecM/wrCY+b8nHFDWKRtvbP3ZLmrV1He
         2J7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414380; x=1797019180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        b=LhHacypCVZPWDPRjWbpMnENGHj/EFkZ15qjmZF+vrc7SbW+l0yHrKLNpAeyNiYTOjs
         u7I1EEh6DX0pp/Ul1Ogbhj9Z+rnYGZ/NdcLrcfJutzYaEYGRQ/aNK3W5R2pbwwXmQoxT
         eGsh8NWek6EQooGLAYu4rJfGd6Fyh56J860FWktfGy+VjEXVY2UC3OoTUAxFgI0cF1DQ
         Kp01dwj2TEvX6vHnS+W5uHQRaXkbQNkPii3vI6dIQrLT8r/KBBC7Dk46ftrwQSbhMxTv
         F0Vbfp9HtG2Ui7hyNPEutDeCCtUmfDdf8RUcFPKoDSZ/VDkVuSxGL3oVoUCyAEQJuMTB
         ps1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414380; x=1797019180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        b=BloBdChSgEqAxcPEi5XMShZ44zLHByzcs/z4YUgIlNvGN3k55Y7je/uYR/h0FuDf5p
         0cdEV9sDKROzDgG8LHnaYiLnkz5aYId4ZwH+8G340gmYI0MlKltYnRzBfO8mBtJt62/+
         SkOmpdKnxpqU5Q7+jzQI7czvzIkMe+kHhQUii9hJnd1yiQIMp/ozEhQ3qont2Orzb1qQ
         i04yCezxrgj0bLssNSb+LTW+NPcD+IxbQgoXktho50tEzbmzUY1N0PgMQa36CN3e8HjX
         6/HIjri6sALXMOGQpXNgsGOLxIifJgwOe44JQxFocNeC+VcPycrq90QzR6w9PapAD+ej
         9lkg==
X-Forwarded-Encrypted: i=1; AL+hErHDps/nWZ6GwTSzamKMKG8Tt8mHK11gHMSD81c6W+rbtOwH27mfvYY5GFfAksIqsKVkr7Lk0ePGmLoDEZJV@vger.kernel.org
X-Gm-Message-State: AB4q+uGEjYRX4oxSmfLlzKKuGEW3JAJa11ZxWrEalZQYJPg1bp3MPI/t
	Ws4Hde6WZHkWh6+GfMH81Owyljgy+fQUtGjpd2T3cKhBEslPXoJWcOawoVEcVQtBzyvlhXcED7i
	ElSBigyULl7SrZ2tKyM/HF/rUjoIvwC4=
X-Gm-Gg: AZFdTZcReSk2NTHgacUOlnocz2OyHN2W8iZUaoFTqwiZKR8vm+w0m72c1+9T0wBiZvx
	wa2rUn0tExhYekHVKnoC07yqol8U9RZjxILMnAEpNvMDN4iPDEIkUEStyqLGwh6zMqc7IOmj9sP
	qzR7NA4jYn0rrk2/7NFX1v6T7nasgv4fNSPmHzAyApDSuYmsFa6SgkOvIYFbvuTyqOPWKxeUQFP
	fQKaaf7JDLlxUgc9DtM/wXommVdcE6S9ocJO1YfEMfDFgZQb8jJKto/SVx6h/zvKSFJS1Us+dtf
	1iNJc0Ck5UR6bPg5hPLefTIT9VNjaTmwvkoDP5h+at0Ok7N8dWK3Ns1uDeTrTh8ODa7obkRAS5u
	00AkgYAeu2rkMnHlbJESsdkR3ddKJoyHf7J5/RQ==
X-Received: by 2002:a05:690c:60c1:b0:8b4:e2be:7a6c with SMTP id
 00721157ae682-8b660d39e42mr13684887b3.32.1796414379735; Fri, 04 Dec 2026
 11:59:39 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com> <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
In-Reply-To: <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 4 Dec 2026 20:59:28 +0100
X-Gm-Features: Aa3M54qMXqN5uKKXqAqg0zv7x9U-qB_gOckYrJw2J_BfBdoYIXyvzgBYL-0867M
Message-ID: <CAGn_ityzrRzgYShoaHiUUn_2X3sryVaZ9w8NqukfcWKBD41MfQ@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more
 inode hooks
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, bpf@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:48=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri Dec 4, 2026 at 3:54 PM UTC, Anton Protopopov wrote:
> >  fs/bpf_fs_kfuncs.c                            |  55 ++++++++-
>
> Pls do not respin due to bot findings until you get an ok from Christian.

Ok, got it, thanks.

>
> pw-bot: cr
