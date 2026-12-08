Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729876;
	b=NaqaDVBEI3ElWTjpmYRq+bjz0mqJk75NOtKH0ECH8xvzPEWQexJmUsBEYO5TvxRT3jR+
	 /FXSJEIvwmo3CrOtu+ljcPQpsZ8p9/WoeNJXrbRFQQzu9TPiZzS+L7c31vQY7Tye44MsH
	 u9XSOguKu+Q7Ybry5JrCJvZU15YaDQHJwH1UQ8+ym9+KKGZepgSVB1hECorUmZ5imfeZj
	 IklZZT78E5+NjNY+U6v+ZKbGICcU+oa/jP1fPGMbvw6h1RPgI/+NDZv94gRonGnifiRl/
	 4sNMX6CwveNfK6g0vQ5mfn9GkNkoFKZpFD5WFCuHBpVrdSTTmV4WJT2EqEFPG5J6cug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=qb6tAg/zZAVqONiTZOMJmVN8vpr+FP3xAVPdf/CAWpI=;
	b=5lbsRT/18D4Z3gzDfldsU4cySPJgt3AdNWmJgVEae5EkigmuXS/iLcsn18+SugyMN3um
	 ZWrx6uhwZj6acIzR9Jg/nN3qmxc82nnaAMsgYzKwQUIjRPQjNpdokb3KsH4FYuv+89L1+
	 bAQ/LefP9ZMAlDVDTr6+SC7boXh55hvGy4ZfaDtua0cf7ZuE14dtY7B438CaVYaoKkaMa
	 5aqhOC0I+kCgDbIVCrRpXU4KtkEqzSKS2He59uPyAhaiyMTaKQnLPMHp0yOKCrdR44nOH
	 RtEadj40k8Znxw5twVD66QvcJxRPL1c/YZJV8nSQLOqo7t1lQa1cVULx1ap05f5R+6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nDp3qcOM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F95606A32F
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 11:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F95606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nDp3qcOM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso352371f8f.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 03:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796729874; x=1797334674; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qb6tAg/zZAVqONiTZOMJmVN8vpr+FP3xAVPdf/CAWpI=;
        b=nDp3qcOMsgfestDpWvNUiXMRPoH7tgfsxJT2bjGHAL/u0EOsEzI9su7u3sApMx/HgZ
         WikTk8b2iFojFGRqN9PIQae6OiWgvu4Kn1b+Hj5gRENphrMScmT2aQYHwTR1FpmL02zs
         63aw3m8fbCojIr3Vp6ts7/zfh8FY0OtwKJL+ZjLBr+80TSyVKKvboG4HWsggDGpKqfBq
         7+/m9SFgR+xnPz2sIJ0NmJtCSVlB4NT/u+oXVnbdze5vrtm70Lswon+i7jPBZYIlKLOL
         U3jDHXQemgGlMpVjnQ0jjUA2yAF5PphKlzheoJQJxlIne7qrhyLpccvDlNwsGL3XLDuk
         oRqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729874; x=1797334674;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qb6tAg/zZAVqONiTZOMJmVN8vpr+FP3xAVPdf/CAWpI=;
        b=OJvyabd3TFoNpCEsMYsLeamzd2nv72SICVF78oKdg7sOPStO4cWjUxuCde+tvdU45u
         IbH4bZPlrpQr/A8nnv0tFCKcH3LHdvkqP5BENFQNljBA2L885cWFLjUA28HQOeZC5ieM
         BwU1cj4OZ62iOF3H3hklrfuYbaJCnfKHLsSYQLAXZcUzehGemC6XjYfjfn9eMgGBfp1U
         Tgvrze53or+RpFAEUMUoJXYJiBl68rvQp96dMNl1EucRqwMBUh19XD5vfmxp0Lbzw6dc
         FSMXP8rbulslujjV2vBDqRieMk6/4NmVNYdhproMkXEfHMgajE0s8m+lL+E/0JQlLwy8
         VtnA==
X-Forwarded-Encrypted: i=1; AL+hErEVPkXii1N2BQlT1dZTqN8A/zgdKwZBtGvxNpsqLLk2oz3HVNh83rzkGmj0RMTzbxw6e6bVQYTxAigHZgzP@vger.kernel.org
X-Gm-Message-State: APuU4Z+eSavYi8/ApGQuuuU8Nu9OOxtnxGohGLw9bTR0b9qLIDk9NYXK
	FwNIukUbOWeOAul6vJ9eKps9r4f6dVyzyuAU/pI0GiJ3tUSlyn18M4/zXym8bgXNYsQ9mAvIM52
	wAhf+iDoU
X-Gm-Gg: AZFdTZfqplAb7yZLhwb/mBM2L6VSPigFvvP0oQ4yemd2NDX72KtQ/WpnmhFdPsExfma
	Fu0Xs84zG9cSXwr2Sj0BAb+Tq16hJKfiZ3lk3Wnk1HtICiGeocGpk+AemXnRjsvambSAp0pZrrI
	b/BG5kUsF/hURQjPT7WORVGpAHpKptXKkfFws7lOH+P+f2yHi8+GJ290y6dfc6qEvhPxFLCCYuF
	PZqaQ5LMjB4L+4imU5fI4NBPzxIJnqlNkJyf9BdylX+34jDqxiB8yKePGAD6k4KwhcHfqIJjLfx
	GED3P58BztdzOjvzIbAd9pHCWTNFxZ7CPcNLiFItA6J7AA4zNhDpm/CuCjpYPcTAZ747VMEwpKr
	xGX3Y3qSX3coo+pqu3vtGbPlx85KubZQ3jhU6P4qEdZmgSFbyf+AOunv/B4N/ZqATG4vd3UMfA+
	oOs3WB1TXbpZS+D0LBi8huIOK4NZ2wKKMjbG1jc5oUbUWWd/zNdI8W6cshzQ1lCb5Os3Zit1tlh
	/nLQCdGcHrD1jTmERySsudeh5oL/8PjAm5uaBw3ZDJB4KpTjQX39wKwwt+Pknohl0Xon2eR8/pV
	BViwG52hz8+f9adjL23VLjYtcdg69X5ryh9ONF1r7/RUYOkm/1AyXz396krd23rGoUh9vL9CaeG
	Nw1Wfsf88+Ye2JQnvcDpKJsnqnRTjFiPTogoBRL++EBrO3BUzIJL+cuL2
X-Received: by 2002:a05:600c:3e17:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bbeb8ecbf2mr262742135e9.29.1796729873947;
        Tue, 08 Dec 2026 03:37:53 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:5a3f:82d4:2be8:561d? (p200300cf572c28005a3f82d42be8561d.dip0.t-ipconnect.de. [2003:cf:572c:2800:5a3f:82d4:2be8:561d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm32784269f8f.39.2026.12.08.03.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:37:53 -0800 (PST)
Message-ID: <dab203dfc7fdf6b9aa172aefb17def50ec23b565.camel@amutable.com>
Subject: Re: [PATCH 2/2] selftests: overlayfs: accept equal lower idmaps on
 same fs
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Amir Goldstein <amir73il@gmail.com>, Christian Brauner
 <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Giuseppe Scrivano
	 <giuseppe@scrivano.org>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, =?ISO-8859-1?Q?J=E9r=E9my?= Jean
	 <Jeremy.Jean@oss.cyber.gouv.fr>
Date: Tue, 08 Dec 2026 12:37:52 +0100
In-Reply-To: <20261208100808.1221072-3-amir73il@gmail.com>
References: <20261208100808.1221072-1-amir73il@gmail.com>
	 <20261208100808.1221072-3-amir73il@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 11:08 +0100, Amir Goldstein wrote:
> Two lower layers on the same filesystem, which were idmapped by
> separate
> mount_setattr() calls with the same user namespace, have equal
> idmaps.
> Verify that overlayfs accepts them with index=3Don, as container
> runtimes
> like podman with --userns=3Dauto set up their layers this way.
>=20
> Cc: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
> Signed-off-by: Amir Goldstein <amir73il@gmail.com>

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> =C2=A0.../filesystems/overlayfs/idmapped_mounts.c=C2=A0=C2=A0 | 48
> +++++++++++++++++++
> =C2=A01 file changed, 48 insertions(+)
>=20
> diff --git
> a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
> b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
> index 5df42cf3e6883..bff3bc47451d0 100644
> --- a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
> +++ b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
> @@ -543,4 +543,52 @@ TEST_F(idmapped_overlay,
> reject_same_sb_mixed_idmaps)
> =C2=A0	EXPECT_EQ(close(fsfd), 0);
> =C2=A0}
> =C2=A0
> +/*
> + * With index=3Don, same-superblock lower layers may use idmaps with
> the same
> + * mapping, even if each layer was idmapped by its own
> mount_setattr() call.
> + */
> +TEST_F(idmapped_overlay, same_sb_equal_idmaps)
> +{
> +	char lower1[PATH_MAX], lower2[PATH_MAX];
> +	char upper[PATH_MAX], work[PATH_MAX];
> +	int fd_lower1, fd_lower2, fsfd, mfd;
> +
> +	if (!ovl_supported())
> +		SKIP(return, "overlayfs not supported");
> +
> +	snprintf(lower1, sizeof(lower1), "%s/l", self->base);
> +	snprintf(lower2, sizeof(lower2), "%s/l2", self->base);
> +	snprintf(upper, sizeof(upper), "%s/u", self->base);
> +	snprintf(work, sizeof(work), "%s/w", self->base);
> +	ASSERT_EQ(mkdir(lower2, 0755), 0);
> +	ASSERT_EQ(chown(lower2, ID_HOST, ID_HOST), 0);
> +
> +	fd_lower1 =3D idmapped_layer_fd(lower1, ID_HOST, ID_NS,
> ID_RANGE);
> +	ASSERT_GE(fd_lower1, 0);
> +	fd_lower2 =3D idmapped_layer_fd(lower2, ID_HOST, ID_NS,
> ID_RANGE);
> +	ASSERT_GE(fd_lower2, 0);
> +	fsfd =3D sys_fsopen("overlay", 0);
> +	ASSERT_GE(fsfd, 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "source", "test", 0), 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "upperdir", upper, 0), 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "workdir", work, 0), 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "index", "on", 0), 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_FD,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "lowerdir+", NULL, fd_lower1), 0=
);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_FD,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "lowerdir+", NULL, fd_lower2), 0=
);
> +
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_CMD_CREATE, NULL,
> NULL, 0), 0);
> +	mfd =3D sys_fsmount(fsfd, FSMOUNT_CLOEXEC, 0);
> +	ASSERT_GE(mfd, 0);
> +	EXPECT_EQ(close(mfd), 0);
> +	EXPECT_EQ(close(fd_lower1), 0);
> +	EXPECT_EQ(close(fd_lower2), 0);
> +	EXPECT_EQ(close(fsfd), 0);
> +}
> +
> =C2=A0TEST_HARNESS_MAIN
