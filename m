Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453514;
	b=MygqJQ0PxOCKmnBH92JpkyoeIEJ4UWrRAp8BLKYVP0Yly/lHZ2PU2WfjXJsUNrC3SCgV
	 xaJX+rcIQ96PXrzn2WqtrReVT8lc2mykAPHHBafvIAVyAdX4Bn4k6+5ranSBtB7QbHGWj
	 zWLtwpjnXjZG8KMYFLB/TlY9Ke5cml59LRFCBeMsmlTQfE8zgI4hy5uyjOl8waRpNydKZ
	 m4TCt1Dmy4CdaOvNs6WcuCZxIzbVETTk14KgvHglKDTDTEnOuM0SjybiZmi6iK65Fn0in
	 D+tazmr6DVtxTaEYsK5gyjOpuJl4of2y/MaDS/KVC+Iq3rZV6MEeKcwfM/vI3ihRIYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
	b=otoVyNQyiRtOZjfNn+3qXk9jSD8nJIveqh/O2s6aYB+EmuVKYaACv2pKTKlHKiCsKa5I
	 GxX2wsm02dB5Vlb1HcNd7IzE0vtGuOv1zK69yfWB/x1c0VC1/9M4ZpZnAM3PN4tHMy/mc
	 S+KgyD8GHoBeBSHOtYfxuIMtOJmmFH8KXODjBAbPCbCX1lEIIDuUWjSGJKq6GZBHqq/9x
	 kQI9aN31Ne/E+TGB59V5SeaImKFYQEP4AHLQlFB+JtsUbbnUxUJ0PwT7h1KZmzam/YOUU
	 bQAuwOULrmKeHiYjcbr+jIthYQkEqSiI3Y9uFW7soSiJWDOSZGBxcKxHnOnWqvdcKyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXcwLc8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1454606A6B4
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 20:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1454606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXcwLc8y
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7d25a7276so1730457b3.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 12:38:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453510; cv=none;
        d=google.com; s=arc-20260327;
        b=V1vdPOhDuDK5rK+ySSYsoUCH/hIvlc7x9KB/zs1zImKbphH9T4yqHIhedC+cI6VNU0
         77JfKxJZkICAXnjW3HB7/a61G6ICnvB6HF2czAMfy6hgu8YfPL+1OgG41wfaF3cH6+78
         UldNI/vS5KX7PS1AXfbPyXmZF94CTlXoup5pI+vWM2njSp6/5n+kV15smBIh52PLuLMi
         q4bbIqxbTktmLFHPrdGnqFdaCNqFS5AUEn8UDFtsqVjPi4c5M0qBWg5zJDFyr8zMp8hx
         2lzcdNYM/IfUI8lGpPZk/6Lx6H3cq6vSpwlRtfViLlO8GnJ0qFHRawiAiKtwRohxGHov
         ChBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        fh=Wb9hxFQBSEBzQciqMrox370s9FPwP2D+HGscsV4y8/g=;
        b=OMRiacJ51YmljN+35UcnIhjQj09CkZ5V/3ie1g2Z2FrDNzQMx6F8JHXeq8piUNSw8L
         mmxndOQNnF0UGEjfE7tELUgwBgxqp8ZIDrv0hRnRKLKDe1oSad2OfYlnLhc+2MhzqBUf
         SgKRVh49Ys7qoHJEbA0IdlPEK7DYbWJJIAMmDRRc7aKr88Xe55+wOMUrvrGkSo/c9zor
         E3Kq9ENvKM5xBH5WRme/d6Y7TuyRuJPFT0VffhqyldSKCtqXMJBeLvn0Cn3t/KBtsydO
         ApM+4dn8poQ8H/G5hGIlO/QZCQTcN8XhABpdXojLt8mr6QMMyzI9/v92gn40emk1cYNT
         Ze0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453510; x=1798058310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        b=PXcwLc8y3vxN/Kf6J7ddSD8Q0InkryRxLV/XgemFu1Pzzd7tylTa5Egaf005r7y1k9
         PdOZzwp0Q5p3c9QqmzCvVpDlvJLzI0v/u//gg0ZK3uN7KAZHpJnhNXq3Jhi9Ayq0oa7d
         XMzSR6QbvZcDNPZCEfdMTMkIpXHaAVUVX77p0rSQdb0aReVe/nV8yprjU3Rxptalcdwx
         ZC6WVuMxwXKqc6TGVi6LfPbJ6Cl8whsciL7gsHuQZSALcHjpz1HPfu2DXy9bDNjn3FBl
         XtFPTbKl1qVf8pSGW2yZEzWBiMkBnfTVtgSVnRK4Cnd4A/OVbyjNv3PmHDN9+S65vWHJ
         iyyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453510; x=1798058310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        b=dsw3J7it720OVr0kO96c5a4ox0tr0ukeWI7vGtx6Wiri/eiPZZUwdpLa3I5FRLZkLy
         lPtjXwzpbcHf2bd+NQkwcdM2ODVc6vsd5eCmPeO8mdy4xzMjqPfZzEgD5/AyPntA3rqO
         zeoWQfHfNb9js8G6qgZ9nm4SWg2iOIraynb/vPIYf3Ntu5eKi5yVlj9aawOyMuJZGkfk
         xnjEIdk2ITjzH2hctwtbgYR+3KWcdrOcWq/Nk4Pq6+89IsSO/543qUix2hxnsYt1GtcV
         GgSHblFp7vgCfjh639p0fpVmtq9qlPe8zoLOWM7jn0EgXSvwNA+ScW1COiq91XvQIHqK
         OSBQ==
X-Forwarded-Encrypted: i=1; AL+hErGYXRQ4clEyw1vgEO6CpMEWXKj17DncBs8kdZYKOrbiX23ZtQferDwI3f1YxCfKGQL+0+SHScOsR+kqI96w@vger.kernel.org
X-Gm-Message-State: AB4q+uEt9LGoCYjbO8bKAMi6S/IWy3QkbNuS3Zc62Aaw3EosDscpqMTW
	dIVebiJuamHgwU+5UDos1W51JwvQxUKY5ZAYb5sadZpNNv8OUSqpD3G3zEZyuEzIpsJf7PS8gXx
	ROCUXQxZshqQUg342yfG0HcYZf/yuO3o=
X-Gm-Gg: AZFdTZf6w2lZA3gaCqHJ+8xi3xjT5rpa7uD2vqwHAVkEr0yQ9Kd9Fg31Zec/8j061Xs
	KGfsBMKriA28l38Szb1YvVN4oDPLEr1wgRc+9HIStvJxBL05O+gunvCWFgjpAMN4xv1WejiRJTp
	9etwqSP36+RFoqybnoJej1mT2vNjOtgYq7XgSCxsv5+Br0Q+2glxZ6BSpR1962gaDsYFuULnlWZ
	ILD2yVS3uQRW8pszVjIfFTN4GTUK77qAtyxg6o/DG3QngBGsh9iA54ZZ7OCfQEVGihPgBTapaWx
	I5cRFXha+SyCAmfUnXmOEE0EuUqSmUOYPmPS1U7MjOVAXdcbShaPVteXobUISWkHUf0E8PVGKo5
	vgCYXsVlbJjEB/vIit54Rk/0YcVQOnfSrLyoGOnqhiysHZcLjhoDT1LmZyZPbN5iZjuIBoM3lf3
	DhthNL+OHHCp7lJaGYRHMw6xPCdNkC4rdHPkTlw2hqSanxoX5dVtvJtRiK1/vmyRf9OZDfTBs3w
	1Tw1tMu
X-Received: by 2002:a05:690c:a206:10b0:8b7:a371:193a with SMTP id
 00721157ae682-8b7bedaeeb7mr9240927b3.1.1797453510669; Wed, 16 Dec 2026
 12:38:30 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203120210.2-1-kim@sondrup.io>
In-Reply-To: <20261203120210.2-1-kim@sondrup.io>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:38:20 -0500
X-Gm-Features: Aa3M54qWItUFe-gbmag2K1V_wYuEXpKUEeK24bKbrBs2suF1kRM3VC29E5gV3yE
Message-ID: <CAEjxPJ6hyWRTDdritUpRCNzq=_pxU3N861Sy2H3r4+CxOVy4rw@mail.gmail.com>
Subject: Re: [PATCH] cachefiles: Use the cache's credentials for reads and writes
To: Kim Sondrup <kim@sondrup.io>
Cc: David Howells <dhowells@redhat.com>, Christian Brauner <brauner@kernel.org>, 
	Paulo Alcantara <pc@manguebit.org>, Jeff Layton <jlayton@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, selinux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:02=E2=80=AFAM Kim Sondrup <kim@sondrup.io> wrote:
>
> When a confined task (such as a container or VM running under
> container_t) reads from a network filesystem with fscache under SELinux
> enforcing, every cache read fails and data is refetched from the server.
> Furthermore, since commit e2d46f2ec332 ("netfs: Change the read result
> collector to only use one work item"), in-task copy-to-cache writes
> (such as through memory mappings) are denied as well. Each failure logs
> an SELinux denial:
>
>   avc:  denied  { read } for  pid=3D... comm=3D...
>     scontext=3Dsystem_u:system_r:container_t:s0:c355,c657
>     tcontext=3Dsystem_u:object_r:cachefiles_var_t:s0 tclass=3Dfile
>
> Cachefiles opens backing cache files with the cache's credentials, and
> Documentation/filesystems/caching/cachefiles.rst ("Security Model and
> SELinux") specifies that it should switch to those credentials when
> accessing the cache. However, cachefiles_read() and __cachefiles_write()
> do not switch, so vfs_iocb_iter_read() and vfs_iocb_iter_write()
> revalidate access against the calling task's SID via
> security_file_permission(), which gets denied.
>
> Switch to the cache's credentials around the read and write operations,
> matching cachefiles_prepare_write() and cachefiles_issue_write(). Primary
> access checks remain enforced on the network filesystem inode, so the
> task gains no unauthorized access. With this change, cache reads and
> writes succeed under SELinux enforcing with zero denials.
>
> Fixes: 047487c947e8 ("cachefiles: Implement the I/O routines")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kim Sondrup <kim@sondrup.io>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
