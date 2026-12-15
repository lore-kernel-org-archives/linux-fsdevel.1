Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323017;
	b=L3wxwQsXpobPXbovXU5jzuIxYtCN2Xpm7VXwTLIIl1NJ5IGSI2jQqgGRzld7Lj83rowS
	 WaMkEuaVIP5fJU/QS4qTTYpYnkaZGd0XNycrj37ATD7gKSfBlXDp3pZKjXYGVg6mwQWgj
	 0CHhtLQqzNIgRPFPYqMEcOhEvwGSNiVjG+sEQ6JB+mjteP/tORle1aeIWskJbrtt8fin0
	 5VMCcone9eoQF8acqxrAe1HgtYabq/wocCAi+v60nQRetYjAlt/cpC02v/hqCZ5x/ltXb
	 ortX9VmdqjhwmKKZNeGsp/rNANVH9gG+HZ4Y5iKIS8YItpbP73q7tdkA+n1XC/63NOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2fq06cOmJQXO1755hpPcDPFtsNXE9k8Rk9bGwy3W4AY=;
	b=t+/Lfj5sUC7PuZQwuCyZ0yWEdtb5fcKhNR17agdqcx8ahGK3baqgSSFzRBwDd/gVhdXZ
	 sJGWYw607azLliKEH9Mcd05vHMDEu7VXpSIUeEb7L2jviSjZAFXYE2NeNjPRysDMRaa1L
	 a8iT08HNVs1T9t/ND34v5kavHMyijPk3ZCrVi1bn46BbEzUVWtqIFipLZHGBER3CjaqUB
	 AZLU7Ph/tFvIilMOXcBUPrcrOosOI8hpwvvd6c/XBuvDHY5rj1olbVo6Na6zR9zpT+oH+
	 kOMLnmS7NTwFOvw2LfVdIeXLIx13xJgkFEzpxngqtnHFISsW43nd31aN+3EHDIRP5Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtxfKjEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02B0606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 08:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtxfKjEI
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b60545f313so157317b3.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797323016; cv=none;
        d=google.com; s=arc-20260327;
        b=orGdBponshpQrYk2bs7joyfPd337jvJWQ3XAq6rcZwseSAkKN1uZq/y9lsSixfELHY
         LXjtHCONHxBucjIVAbQF32v5RE4XRY0WQK+ui0dV16BFSI0mkdHs9wfkTvGv+TgtKHxp
         lM96Vt7Cv16qBbIRTfL+hmNwwdX4FtzVCcKhafIFGsYXmuALUkFyTTZ7yT8WpkIKd86n
         MBruysoj6eHGIz/qqA23CnZ5ZPEmN9OrJgsxWS2A4g5Ay+uDnscwwoi+vOzrLFN7Xodv
         WJ//Cdru0lKmLR/NvBy907QTyFEeHhaOpb6rZibA3yJaG/MSfDFt+GHo1lPdT3TmTjii
         TyEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2fq06cOmJQXO1755hpPcDPFtsNXE9k8Rk9bGwy3W4AY=;
        fh=Qwk59oSb46nC1i7Tj2S6in4SPwS4GtSkad+TGxZ18Q4=;
        b=RVy4Z2D2285d99ZrNjbphfPNsZZf8rvv3FNSokqYq38pO21lW+vg2Xeoywz5qEq0CV
         0Io+/jpJEukP4ouumujHyO+FEdZrlEQjkd5qVfljtpcQJ+FXrYpNMXXXffTDSHxVInCH
         EAtfeuE4/u87eOet87iN7PVkR0977clffy5b+liFSpO+jsiS3DpPdQpl993LI7unGiF3
         EVZrgap/gQ82MOdrtA7tLVunHgvnVzFcEC6cChunj9DZ2QlhtKyeNGSe/KmELl/bh5cc
         OFwEr7GN9kS+kgtSWVqiigX5vEpdcCW6eSJ6jAEFqJlNn4W2GKIDaI4GoQ7+VNSVMUi/
         cBXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323016; x=1797927816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2fq06cOmJQXO1755hpPcDPFtsNXE9k8Rk9bGwy3W4AY=;
        b=JtxfKjEIJ0Ci0yb3E3vvYo+s8ha3nsJx+5y7SXn1FQYalcYGDlzuK0tPHfHSS4Z/w4
         cfof+BuDmKGY9cEOESEz9JVvdWymXXd5UOVlhNDb1PWzt1iEopYx+4M2iBieio6xesP+
         bXzK/vmbrFsKpOtnbljZgE/kuwPm5wgUgaaHQF2J5XbQCNZoGtD4ttpmOu02gsKdqJ/D
         FPNKABSQ7pIluXHqZXDdLVTp7FWzcuFUo4Op0N7bzaxULJ+pDtPdWdP5qPHkhNGsB2ae
         mOrBQvFMojf53mrzm9i+xuvfZvs/ndqjRCfqnRMYfKt06T/7z5awnofebVURV/MdaveE
         opfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323016; x=1797927816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fq06cOmJQXO1755hpPcDPFtsNXE9k8Rk9bGwy3W4AY=;
        b=GYHh8oV6MRMP0q4v5PZ454kwv7s8QSdcRILHlhIOJBM7sdVcJNUsrmDoM3xLFrdC8v
         e2q6UF9DCcp3p+0ZTMH5pt7WkJFnX7Lb001znbj6ENVWis7MJkF4ltHKBus8yls8mv1U
         O+quXmQUApxZvUurjfvEW+cOYF8NlJP2SI2SXsU4uqoXTSYRPR9D8eeBIX+bxsS2K5Ll
         xIHi3TPymjYRroCi2SNieWKXgjtJGgMnnppGSeimTPOEZZt4BiGWWyTM7ScTR4JJpZy5
         SMib4Zcv3Otk2HXFZYdo04TYgUEhaBe1MK8RpwABcl/yihOZC2YOIdJFykqBid64ClTl
         LB8g==
X-Forwarded-Encrypted: i=1; AL+hErH09+QOi2ehtm4urw3EDTl7AXtdcDemfq2cTqlroT16dsFur8BU0YIir7+PKJj0zoIVMmfm14BgZ1A/fHAB@vger.kernel.org
X-Gm-Message-State: AB4q+uEqdbES2BsV4xcAUe3MZqsCk8EDGON8NjuXWGOzq86eQsFtEbBa
	rupB6Z6aGFOqWC84WjGiP7N2xnqY8EFGkO6ft5JVf6QH25ZWgkfeOqWoWbiv4KTQtfIxBf0MjTn
	qDgwJw5A8ReyMK7ZIwQABA4dnLYIC/Qc=
X-Gm-Gg: AZFdTZenhOKwLQykor/L6M8Yc73J+kCHqEkAYKXh1jnTe62KT31/cY4Fgg6L6oYTbIw
	TdK+HYYCRgu5lrv3oZj4dWEUUHQTYwVrYpq+u3vg+BXTXJ4ix8LJMB+Jj2djGSA3Nt2aY92On3L
	vjmdbUUZogtLRlKCyRcKert2zz10+CJv3C0d2TAsj1RRLSKpvuzT9A6Ne2WJ4AQlYNI00das3cn
	cVYSYfc5CdAlLMQgVMBpWpg6rHOoKn4PM/8j+wV4E/mqrVcYkdX93QVYqo8+gmbIdhL3V2i/Qdm
	WVf+OFAlmQt9lc+L9gFGHJ4ztxZK2fVJdqAz50eGUcPsTBHoo4O/3lTbcYO7UkphuyqTMucXj6E
	91F5i7gXa9EQeL8Yk9AD+wrWGurc3IJN/rqA5w1Y=
X-Received: by 2002:a05:690c:8001:10b0:8b6:f56c:d548 with SMTP id
 00721157ae682-8b7a549327fmr8890177b3.1.1797323015697; Tue, 15 Dec 2026
 00:23:35 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215050512.547015-1-hyc.lee@gmail.com>
In-Reply-To: <20261215050512.547015-1-hyc.lee@gmail.com>
From: CharSyam <charsyam@gmail.com>
Date: Tue, 15 Dec 2026 17:23:24 +0900
X-Gm-Features: Aa3M54rshoH-_ak4N0qqZES7y3TOqt6sr9dgkyEQVW2WJDGKENheamFc7VabCz4
Message-ID: <CAMrLSE55X1S_wU1oa-iRGVwQoMZVyP_DupTz=zthcr4o2OStow@mail.gmail.com>
Subject: Re: [PATCH] ntfs: require the root inode to be a directory
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee.gemini@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	cheol.lee@lge.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hyunchul,

I tested this patch by itself on b327e561ac1e using an x86_64 QEMU/KVM
kernel with KASAN, UBSAN, and lockdep enabled. A normal NTFS image
mounted successfully.

I also tested two corrupted images: one with the directory flag cleared
in the FILE_root MFT record, and one with FILE_root replaced by a valid
regular-file record. Both were rejected on mount.

For the regular-file case, the unpatched kernel attempted the directory
lookup before failing:

    ntfs_lookup_inode_by_name(): Index root attribute missing in
directory inode 0x5.
    check_windows_hibernation_status(): Failed to find inode number
for hiberfil.sys.

With this patch, the same image failed before that lookup:

    load_system_files(): Failed to load root directory.

I saw no KASAN, UBSAN, or lockdep reports. This confirms that the patch
rejects a non-directory root inode before using it for a lookup. My
corrupted image did not reproduce the crash in the Sashiko report on the
unpatched kernel, so this test does not establish that the reported
crash is fixed.

I found no issue with the patch in this review.

Tested-by: Daemyung Kang <charsyam@gmail.com>

Thanks,
Daemyung

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 2:05, =
Hyunchul Lee <hyc.lee@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> During mount, load_system_files() uses the root inode to look up
> hiberfil.sys. A successful ntfs_iget() does not guarantee that
> FILE_root is a directory.
>
> Check the root inode mode before the first lookup, as we already do
> for $Extend. The existing error path drops the inode reference and
> fails the mount if the type is wrong.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Closes: https://sashiko.dev/#/bug/linux-c99fd534-dc40-4d03-8dfe-0d19b8854=
2e7
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>  fs/ntfs/super.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index c091825e2c70..1e60d68e376d 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -1902,7 +1902,8 @@ static int load_system_files(struct ntfs_volume *vo=
l)
>         kvfree(rp);
>         /* Get the root directory inode so we can do path lookups. */
>         vol->root_ino =3D ntfs_iget(sb, FILE_root);
> -       if (IS_ERR(vol->root_ino)) {
> +       if (IS_ERR(vol->root_ino) ||
> +           !S_ISDIR(vol->root_ino->i_mode)) {
>                 if (!IS_ERR(vol->root_ino))
>                         iput(vol->root_ino);
>                 ntfs_error(sb, "Failed to load root directory.");
> --
> 2.43.0
>
>
