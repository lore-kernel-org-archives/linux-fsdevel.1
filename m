Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145271;
	b=z3YT5VVS293gbSr3HXg1QB24M+pk356I5nH9cZsFalf2YmonzY83SjlWyIkh3mayADUg
	 VTpDK+zeO85IZIPdgBQ6BizGFZZeL+5hYpk46YtxCjIkyfOuzENG1g77F11nQl0bfYjw+
	 anwPp2m0U+4ZaMlNXT7Kjf1hFLYGoYdJnxIKoX+cgdYaw/bpmQXrtFPG/Y44o2PM4ERrp
	 0TCifpwV78kbd8154EXj2YGBrqMspjEp0TojP1YbGp+2/Im4BGzWjbKcw7yGWoINrDcQ2
	 2qx85MNhgps87E0Ay82Vz9H2ZHZ3hSf5am0ISflWyFkTwHvkpvQY1vyV5EEpT3evKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
	b=yd2thyvLJdzxUnP3h6BmCrlCPVDi7sA448Gi9wzB03leYk32ANgt9c2jpnmfQ48ihbnD
	 SM3Puaemsh27I2Z/FJS4D1j6nn3wRU8hjTAhQKoe2k0uyF2eJijPSfA0onqE7vgzl6gST
	 MbGBmtKWWiEP1etMk5ut2Y4BZUQ5iEhkcouktu+l4wzws3PJ/y7bJYOhZ+vKhpWiQ68vy
	 rbvz7yqFpjwvi/TBNu5gPYRb45V/sNHofLB5r7qEai77b+mktrscZvuJ8Wn/NgmiIY9QR
	 wcwNEQuShlyv+740hPpRPA6r9cIrjqw2i4+mfGjgxge5dwhPSzesKRHfNnovfHB1i3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iUz8C1NK;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BCA606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 20:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BCA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iUz8C1NK
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8e3244f6cso29536057b3.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 12:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798145270; x=1798750070; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
        b=iUz8C1NKZ6mSZMDcAQce4bUneTmPjDEgxBr4lx8OmpPW0Xv/yuxdJQ+LL/4OmXwpZx
         S6v1GGX3jO4QK7Nhn/o+4FHTHeZxczMnH6kRgV7UeVJYRBFcKnNqEtjJLmnL5gJPcURN
         RX7dRKFwIQFK3j7aFoAcCpj0ovEgr57pG4dBISNp4UREFU9fWla9g9QHSJhN3coSa48j
         Tzpq5bQ7/Xw4DN9i2p89HHmeF8usN8409Eiwo69scK0tZ+b9A997yThKhrZ+S89zLj2d
         fw/G//27nnyNdwr62zJAeYdWOp2CnYFzIqAzvPEzLChvIZbjW7WNe93DGGHdxy+BXyxi
         uQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145270; x=1798750070;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
        b=FR7Mbm2H00ocS5etjE28CWgI4a18+sbszfk3IcW85wfuWWum02Hmn2Lhvp8Tghr9cX
         T1/GhO9QNG5OY5ZWZzkmMGuxj1YnaTnC+RDtDjaAulCABuzpa0PpVy/R62z0p2B60Up8
         2FjdNzs6oLwyOUiuYpUlG/qN17bbGvYFnHMJrtHcxBO4BHUmOhGBtGHnzw9R9xpUWjUG
         bxNkZHFQwpK8q3pPPjzsmTRM4yo7lBGVWIr5UIPShkoAZ8sHV1yoSMn+u7mYkGvjFbIu
         u4OKdaBkihhiJyqa9iYPKKp8F2uy/VdsOuuG9YZMgWOcj7fed4IfjtFrGOQUyvJnsgXl
         fb1g==
X-Forwarded-Encrypted: i=1; AL+hErEfbWvNNYP6MX/N6OYrpUcGoq30oZp/K2qQhVY82LY4t3C0m4TscxHD/ryF3twRsuvXXYYAvzjJpGnDdLqR@vger.kernel.org
X-Gm-Message-State: AB4q+uHUM+JMvPRpomHzIa9+GQWvkMKD7G5Jpg6ZAAlinu4E6spxDY/g
	z1jle4BoD5AnJ3CzkHbEEyUmbDQtVoO78n+ML30/j8dPAFPy2vPFaqiLASEVyacAGbs=
X-Gm-Gg: AZFdTZf0/bwMi2/4oUSkgEZaIDtbXpSS3e5lapfzhivGSdN+36uWy7j1co41Z3A0FIg
	FBH3PDfdR7BZT91cwK36gjexCHXhtzdKExPMLssP9LLMJwxNs7cw0kyytfPFbztPW4xB6sYp8QB
	wSI1RzwRx3ZqZ+wi2fiwNhDXrnTZ2O72UewJFAfLdDgULlmhnBnuTT68B//R6DhZTslqOW257Ky
	+ucEUVXIIAZHKK8OiH5wUpVGf1W5Yzh0X2Zz+rbwud0kMJWrFEaJvtrizZuGD3ANBPgYMyX1hom
	bGQj+p2vy5xEY6nRFXMUJrrb2HOHhppck7kgSdZuGybTKTm33DpFYVqjOEjCunYUEWt1ToiDDM/
	bVL2c7LgsssDuYaj+iE/22zitjCf5D2iZsMyld1neYlq682lj1jEiSrAbP950vY0mTbyaP6/TGY
	USPSQUdl6D6qXdENmHHTw4lkFrZz5cM+FGUjNnJVr6jgMyxKRMg3HjX/W1Bd0eeobC5NW9I7Zo5
	rtxTaDxXIlVetNEydXG+uvGb+VNIt3oISXV79k+QADcKeCsOp/eZmc9tPQ0//9gQMjYpNcvghpo
	F4xy9MsD7RC0htRAcBWDUIknrwIAyqLWzNjb71ar5yaG5hAupZMCwVxBQQ0hyXkWUqp9NVi541G
	GGufV7bRVpJeqtKZ85+wuVNTbsFEXQA+uZqlefRMDcVtoRzzUJ6rRe4WT816Mipj5fqHlU9zJox
	7oKrpYW9M8nRwUNDqemX04QCrhWi5AxFq1SKwwhkmj
X-Received: by 2002:a05:690c:3588:b0:8b9:3d80:5505 with SMTP id 00721157ae682-8b93d805d4emr9603647b3.57.1798145270343;
        Thu, 24 Dec 2026 12:47:50 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm58310087b3.43.2026.12.24.12.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:47:49 -0800 (PST)
Message-ID: <defdab3b829681cdcaea5db51f69e70f3b648f2e.camel@dubeyko.com>
Subject: Re: [PATCH v2 04/10] nilfs2: reject directory growth beyond max
 file size
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, jack@suse.cz, 
	konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 12:47:48 -0800
In-Reply-To: <20261223225121.304-5-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
	 <20261223225121.304-5-ndokutovich@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 01:51 +0300, Nikolai Dokutovich wrote:
> nilfs_add_link() appends a new chunk at dir_end without checking
> s_maxbytes.=C2=A0 With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-
> bit
> kernels dir_pages() returns ULONG_MAX, so the "for (n =3D 0; n <=3D
> npages;
> n++)" loop can reach the page at EOF (n =3D=3D npages) and append a chunk
> there.=C2=A0 That extends i_size past the limit; on the next call
> dir_pages()
> wraps to 0, so the grown directory is treated as empty.
>=20
> Refuse to append a chunk when it would make the directory exceed
> s_maxbytes and return -ENOSPC.

It would be good to mention that this check also ends the
"for (n =3D 0; n <=3D npages; n++)" loop when npages is ULONG_MAX.
Otherwise, n would wrap to zero and the loop would never end.
-ENOSPC is consistent with ext4, which returns it when a directory
reaches its size limit.

>=20
> Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c | 4 ++++
> =C2=A01 file changed, 4 insertions(+)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 30e2ffc13a33..cfb51aeed3e4 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct
> inode *inode)
> =C2=A0		kaddr +=3D folio_size(folio) - reclen;
> =C2=A0		while ((char *)de <=3D kaddr) {
> =C2=A0			if ((char *)de =3D=3D dir_end) {
> +				if (dir->i_size > dir->i_sb-
> >s_maxbytes - chunk_size) {
> +					err =3D -ENOSPC;
> +					goto out_unlock;
> +				}
> =C2=A0				/* We hit i_size */
> =C2=A0				name_len =3D 0;
> =C2=A0				rec_len =3D chunk_size;

This looks good to me. It is reachable only with a directory of about
16 TiB on a 32-bit kernel, so it is hardening, and it is fine without a
stable tag.

I tested it together with the whole series, see my reply to patch 3.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
