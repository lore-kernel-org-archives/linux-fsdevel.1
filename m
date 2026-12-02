Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170158;
	b=4+h08BOrA8vmVIWyymrMyRQzQdQk2xlH4mKnBvgotgW4yfwj4ehOwuf4yQWezfMA2XAT
	 Xt2V7kRC9aEZ5JvIWdKN2ivqXAkLyVXfypma5Xziuu+c7Gto+Va0aEwxj7BmgbyoTgh9c
	 Wgdg1/6e0WTqA58SG9uTC7rlW4wKUpAcrK4QRnA5YkE4Cd7FUcakM9CKLUQZq9xEEIBAi
	 Dbt7hS8BV4KYXe/zkDCz3Wx0yxFiJTj2dllcT0e0pGlyapTb9RcU0nz0mljwcL9phyu72
	 G6JGTWEgkzy1S7dbH77yrXiI/ZrdMkaxZkNWLegXpcNQQlY6Uc59GT0iaxg3lbZrOMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
	b=zbTDYI04L5HiEwmM6FhS5+kgV+jOh2depXJ2p81rIdRFGya5neKbL63+6pV0B9KqQudQ
	 VBG+dxRaUGc9FpK898HBwuiK8uzHfQOPpeKB9gbhi5UYzfKU8J/DV2BGEC4VUTvLrmAOm
	 zx82wQCnjz/4DOAetOzIG+l1WgC8WAjkjQ6Vp8fQ5HnQ2iGeWu784JxeZf/juoE7XzMiJ
	 HBB+dO4FQldpwY6QUBPM4MfOdnNXO1QN8IRoknWAXU9wuV3W+gQwM92+it0lqFEzzr8dm
	 aZfrsT0JERKN/u0VqZb1N/tByqYatEInwnGupKtTP/IzDp/lc4FMsqSvh4RVDnL50ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83820606A323
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 00:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83820606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso6300497a12.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 16:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170157; cv=none;
        d=google.com; s=arc-20260327;
        b=pufvyjDi23ONPM6PUO9E0bw/JUKr0h7MVEfm0bF283CVauxhMLcQHF5DSIKzAqSZL7
         hOkcs9y8stcT0yLvbFv4dfv31Uiu7paYwNIf2AX7f66MOFZgsGbwLro5uYd1jVLDPaTc
         HU1dvFn++hDj4IHSlZlnVUH9hgyzSp8Yskfy6gXMsMomN5pidIyDDQrQ6roxgE8gfoDb
         0NieL59FoUEjOZNXIP1OMWsXgAKKLXz5LOtSUt17dLsWy3iFJnpnnEx0QSs2kuveTfgX
         IykARiZT5ZycoQSoGKYSaBWjrW3nK0PwAmZpcsDCieLdz3qxiu/IV9pTz/hEu8l6Pj7L
         Wbcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        fh=egk96bcg+4ZXvlf95JHwRXM8x7wds25ueS6i6Ei7Ydc=;
        b=RPOopWBqZkZhikDVve2FU/dNmn1DYpu5HFojFb+tsIREUz/jM6o9/HjFM50my4H+XZ
         oudVWRVIUY/oKPKS6WPl1maYeNFNCa9dy2FISrdWjsEARjP0c7/pypUfEg9myDglewOa
         rflGxZJcxZGsiaS0t0DkX8OZkWQ2KR4faoUpGTUFOdgEOsZQFu4GeXI0OWc/7FmlPzP2
         dXVCuP88VsZco8t7MVlBXxtqLv8k88O5g4MiPl9/De+vTbUeSq3JUs9EJIi9rOZbx+bo
         7WoT85oUDRr9G1T2WLfv7epCW4UBU2U6caTJZ+VPCci62gyMaj7ru6tAk6Uquqzw3mN0
         xP/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796170157; x=1796774957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=APMG7U5ttnU1ETjmeXf5nQpYW4dhpbwXi1hqYuiR/Su1c7RqVr4cjxGUiTjvJJWSQ8
         UxlsDuHB3CwwWf0clAgHqnyx1gFgEfwCEFdbXxaieehuU9kRva+mWg9baVMLyvnr4x4q
         rCul4Z35jc9SScWtVHdAzRUjpqe4AoJDFhLet/4hNrWqYQqNQKGLXjd/gmhEpbEzJgyP
         mzCV+tofcgrlqnqIxXdTFmMVPec3mhlyqhvWBKH357CGDCp4jI0qOD90yokLVScD32Km
         WZLgOJRnP6KjBoFeVptZRm6PidfJoi8AKZFMBRKwXnpyN4MMFkurkoewYZcgZX66dEcU
         WEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170157; x=1796774957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=T4yvJShcU3of4AWEoE7HK/OQt/wykDYN1DVHvOJU6CQB1LLzPg2+gM+xvCpaiCPjoo
         2pZwjRtJgg1BeZG7rr9jD9kKKRsxFgy63IH/xAYQu38KAdoI1HL/iKEPxIZKFMXJDvY7
         liK320MMMN2Om9zLPCOUs4Kq9pePbD59yM8jSNZtpfxlumfdBPPbvInsP1tvREj0z1Rb
         HqZ1wkNzvpq+6t3I9GGfH/FJTeM7R4zWothdUB9LmoCoxyOPI1K5p6e+4gkEzUhnhT0a
         R2l1NhgKewHZMscSK7yYVNIz/tGjCXG3h3y1EnKgdW+zemBbx4dL1L/rOqMCbbIHmGEW
         RqGw==
X-Forwarded-Encrypted: i=1; AL+hErGlFEjmZPMfISaIJB4Y2oJimFW3bsV6GWI9yKCwQskdY6oLnIWvQ2V5m7cTWxEceADiGYQLfW5IcJL44Y+U@vger.kernel.org
X-Gm-Message-State: APuU4Z+VS2ECLcS4jjkZevJTQ+RFiJtNeBpADyC3aqZ7VpsNNXH7b1mU
	92IYCDHlpKtC3h7OaarXv9sQFiG93Q8Sv5ytHf7KkfP4pQWx4agWp3SiB/dSrPiPtxHdXTjdlAK
	WmQ/kQ62HF3C6B6dg8uluhtRqinng3wLVDWdR9KRc
X-Gm-Gg: AZFdTZe9sqAyV+K3f5fUu6YZIyZqsTnfJ8g0rgLQDvgf44rgVNzExtnTPh4GWRCLqeb
	ibqn6gMaAuKBzt0+NQ+pGkJCzLVlWUqYDLyWIBE1ZPeSVUYgrvmJDb9e2mI00jDXMIxWsj+cQGZ
	tMZdgMxc7+e4Tn7fmFzlVF6Mg1RRrwL1ivcEhAobc2I7XBVf1TQ6rYAtuhhXBuVk0qEQIX8H2IZ
	QpAijwdQNXGUxj/QCZZWTKFEudQL2mo08BqUzUJj4nY0DB1Q5kX0W97qHF5vT7CnWO5ChpXuTu+
	m0Hvi+eJ35JGc/pu+ZvqDZA6rTqY/Rg+c2E1GyZukF5YXiYhbvRs8dO1z7lopsZFWYUwN2D61Fe
	8EFSdtOWZ7H3zccRqNn4bPhEV7F2tJ7P+o2pXguA929trZLCo3+han2a8tXGEDjBLlDg4o1oGso
	HhHfYk/GJtK1HJwg==
X-Received: by 2002:a17:90b:4b85:b0:3b0:96b4:ceb7 with SMTP id
 98e67ed59e1d1-3b41c7c2384mr39523306a91.8.1796170156684; Tue, 01 Dec 2026
 16:09:16 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-work-exec-update_lock-v1-11-e489035395b8@kernel.org> <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
In-Reply-To: <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 19:09:05 -0500
X-Gm-Features: Aa3M54qyPay8QCCB4uzKqa9VeProNDBx1Y_Jb57-rotGOC3Czujre5K1kYLbi_A
Message-ID: <CAHC9VhRzqXoZfVV63Feag1h6qG+m69+HHXV_8DKbXP29OP+mkw@mail.gmail.com>
Subject: Re: [PATCH RFC 11/19] selinux: revalidate inherited files before
 taking exec_update_lock
To: brauner@kernel.org
Cc: bot+bpf-ci@kernel.org, jannh@google.com, torvalds@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, acme@kernel.org, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	selinux@vger.kernel.org, kees@kernel.org, linux-mm@kvack.org, 
	linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
	david@kernel.org, stable@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
	daniel@iogearbox.net, martin.lau@kernel.org, eddyz87@gmail.com, 
	yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 6:49=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > selinux: revalidate inherited files before taking exec_update_lock
>
> TL;DR: Moving flush_unauthorized_files() earlier changes the comm logged =
in
> SELinux AVC denials to the pre-exec name instead of the new program's; as=
ks
> whether that is intended and, if so, to note it in the commit message.
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
>
> [ ... ]
>
> > +/*
> > + * Close files for which the new task SID is not authorized. Called be=
fore
> > + * exec_update_lock is taken as closing files may block in the filesys=
tem.
> > + */
> > +static void selinux_bprm_revalidate_files(const struct linux_binprm *b=
prm)
> > +{
> > +     const struct cred_security_struct *new_crsec =3D selinux_cred(bpr=
m->cred);
> > +
> > +     if (new_crsec->sid =3D=3D new_crsec->osid)
> > +             return;
> > +
> > +     flush_unauthorized_files(bprm->cred, current->files);
> > +}
>
> Moving this call changes what the resulting AVC denial records contain.
> Denials from flush_unauthorized_files() go through match_file() ->
> file_has_perm() -> avc_has_perm() and are formatted by
> dump_common_audit_data(), which logs the program name from current->comm:
>
>     audit_log_format(ab, " pid=3D%d comm=3D", task_tgid_nr(current));
>     audit_log_untrustedstring(ab, get_task_comm(comm, current));
>
> Previously this ran from selinux_bprm_committing_creds() in
> begin_new_exec(), after __set_task_comm(me, kbasename(bprm->filename), tr=
ue),
> so the record carried the new program's comm together with the new
> scontext.
>
> The new hook is called right after close_cloexec_files(), well before
> __set_task_comm(), so a denial for a revoked fd or controlling tty now
> reports the pre-exec comm (for a fork+exec, the parent's name such as "sh=
")
> while scontext is already the new domain.

While the "comm=3D" field in the audit record isn't a perfect tool, in
practice it proves to be rather useful and changing this behavior will
likely confuse users and admins.  We really need to make sure that
current->comm is set to the new value prior to calling into the new
LSM hook.

--=20
paul-moore.com
