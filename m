Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301676;
	b=zUCQPTXHkhalrXXNjwGi2+6Y0tpoyIamM9zkyK8OxN23Nhtx2f1dZLLoZ/QQQjQifEy2
	 Tuu0NqPkxtdFBtbmR6pZG4GlKddisGr0mTgWq/hioWLLmhYAouhnkvYgz3TtR9+qx5fXc
	 Dhic/A53/5tUP7l6cH2mIR31bpyVgdrR5US9lkEcPTQwPwokwzTtK+1Yaf6AtzCnJFFVQ
	 Y4Jy6n7hzyGVJJd2381NjtS06xybMZqVRLtPGm5l7uvjU5ux/eVrZVGNer1e6YyVaTznZ
	 Kt9IRNeE7FhRLHppxe+4zbeclTF3FItVmbBJFlOhvefKAAx506WUU/jiZjjkpTHb3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301676;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j0qtomtFWo428rRd5LSQN2y/uMOHGcFlEssXvILBXnI=;
	b=lpTH+CcNrrjdtaI8uNyO9Qm+Pl2TgCa0RZy/jGWZcdudQDtIiHWeNXZIchgFu3LC6bht
	 7RAaAJmIiu/29bnC3MlGcCg1Io8A15yofO/H/sqqhrGQVQT/MA8cn9jr0Mjbw5x8Mm89K
	 MLlpkBTf/qzF+/zud88gjo+ClIoVbITmAJRen2oxO4tlaNlXbiXPWMS48iM/H08UxuChd
	 P11O4LS5mJP7w2luja0Dlh3kV6S+LkdVNsWHLIZ2NUDwprM0zjZ/0hU8PZUgpZxeVzLg2
	 yuQEqZ/+XhlOtSsarpHuFAPKgdr4rPSdMMbWQZPnrerWjmqfOXgiOYQhoqpv3q4GJoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMlPEyhH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C16606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 12:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMlPEyhH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABE91F00898
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 12:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301676;
	bh=j0qtomtFWo428rRd5LSQN2y/uMOHGcFlEssXvILBXnI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XMlPEyhHDng0YQnRurowPqPmjj+KWLQF2DnBuVcDhbCsIBW54XpXC9V0vX77Cx5ze
	 /o4D43CbK5XoN7c4PGcOGiTuzj5x5wqPeMZz3TD9IX99WV/IsYJyvfTZS2eNXi3gny
	 FaxJzHpEGrAovf4wjcstIe67ZpaZayNcgUtJogah8feFHzfk90lChwchRnlGxYfe51
	 x/zHTeogyLVh4Wk2Hpou8Ms4iStYLnzGHbfTvY5VpIs6Q5lkFC1c5KMdiw0WeAG1RR
	 8iHH+T/egkotzcD0If95scxmmZw4IGz00Bz5nnOVJGVkwrlD8pCZ7AGdHIPMnoftlj
	 vE45PKSCenCrQ==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51bf011392so1137977566b.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 04:41:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEC0PFel42a2wSPOHG5fqsFJYPguRSbK4DyY81j3QSdvPH/ssM0UOmFtBiS/2ja2ih2EnjCw7WmWswagmZe@vger.kernel.org
X-Gm-Message-State: APuU4Z8kva0Xzpkpz7WX8Wtb6OL51UXNhjqd1yn8WqtsHdjZ5KenMFqK
	r/Z4bs32y9RXDBqEONXH9D6NG+Xcu8+tCXhaE6qysUEt9RL6CpA7lM66k/PEXq86vz1RtBKLKPZ
	ftDC+sfhCVwYhYcr1J7s+CssMx5h8mI8=
X-Received: by 2002:a17:906:7d42:b0:c4c:d6a3:f4bb with SMTP id
 a640c23a62f3a-c513a999e3dmr2928832666b.10.1796301674784; Thu, 03 Dec 2026
 04:41:14 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_18A8A75484EFEA11682716D3E028479F9807@qq.com>
In-Reply-To: <tencent_18A8A75484EFEA11682716D3E028479F9807@qq.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 21:41:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_jMePd091B=hbUac+geAkt3JVTLrUrdJX3QWaOznk0rA@mail.gmail.com>
X-Gm-Features: Aa3M54q8fDT9vWzT54cWNhh5soScKEkFkI5Rf62LoDRB8Wq_1cf8Bur0oMZAJHc
Message-ID: <CAKYAXd_jMePd091B=hbUac+geAkt3JVTLrUrdJX3QWaOznk0rA@mail.gmail.com>
Subject: Re: [BUG] ntfs: recursive mrec_lock in buffered write to a resident
 file mmap'd as the write() source (possible deadlock)
To: Guikun Yang <yangguikun19@qq.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:09=E2=80=AFPM Guikun Yang <yangguikun19@qq.com> wr=
ote:
>
> Hi Namjae, Hyunchul,
>
> We found a lockdep-detectable recursive acquisition of
> ntfs_inode::mrec_lock on a normal NTFS image. It needs no crafted
> metadata beyond a resident file, and the trigger is a plain buffered
> write whose source buffer is the same file's page cache.
I will check and share the patch with you.
Thanks.
