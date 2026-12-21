Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797832523;
	b=vHr0FzskEqNeWIoDebMbxMBjJGxHrXhfSM7edjv74d+cQub4E7EGdoejPw8Et6Qa2JdX
	 L0Fyfce90OQKGmZVimJ/qmTc621TtjKarfFKqBMwdWg16Bw+cX79YodRUNF0VYBSA3xJN
	 5+VawKIj7/N2o6Qvm3yKGR5ZgL5l2i6SvuN1bZREnDJ3T/WAl621UCXJHwDNliY3KDWco
	 kn9FF2GSeZ5nGTtB4lf+aKKSMla4+JuUrkZehwhzgerBb2iMYSyUdCZp3BkO6YpUulQXO
	 qc5hGJmeuCC3ZZ160JngFz6+7xxcewEHmdAtWr8OIS3w1QXEVehXtBuGDAzEzPUihlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
	b=fsmF9tmO5LQIWQ7o7h/cdr0T7xeHF61hhh4aN6c1xbolRzrFDsa0V5Ldj/jaQ02GjzBk
	 VuhhV46XGaH+IWr3RsEzxlNlwZLEpag6BAHtipM34mn3jfBlar0gz/nHHDFHB6XTrEiVe
	 pxvQ1q8z+ZzMTOcbQY0XwcPWJaQO+UZ6yE5HSFeuvM2Y5U4k5GZ3fd3DjZ9nJQHrsiqff
	 PsIdyfGoKSYC2jGmx1bx25o+JDqNl4cOAVH0zPdtziaXM5Kd7rUZjQOe0puqTbSMSAcRU
	 Gf1ACRXK/ZD2dw8wgltUPPJUaQFZtl+Kfk4l8srMVMbVnpRAHCnGcyH4sCQeUsStvSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4s2XU3Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A251E606A334
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 05:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A251E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4s2XU3Y
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39d5028deso2531504e87.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 21:55:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797832521; cv=none;
        d=google.com; s=arc-20260327;
        b=Oawp19nf2tM2nMLh+tHpCBLqj1boEP/2kbnlYcan6DOpNuPiEez+4pvvvJyMFrk40e
         99KBXvO0+3WV5lP4uGA0zjTcPAe4CqHyIvcrci+269YuHFLD55oR5WSGDVEz8x+jeI76
         9z4oKI8l4RAVxsqZaf0u4FapqDRgQleS+1THzMVZFPkW86XoDj0xueJ6IaG6YOpCEsju
         EB+tt/aMuRy5Bq5ERlsp+4Q+i2U83Py2sZeF2l/lWtxd8GyGsSi+kXp0V3Cnm0H04hHg
         COhWSp2aQdu2K2IIsxfF/yIgoKuL0C2chDnyI/GxnPGShBkU914qrNBduaziiYALP3tb
         pfVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        fh=1vuvPsWVVpcfvLaV7YWhZhs6lC0I9y7QxazUbrv6Heg=;
        b=Ro3lFw88yKaGWspbul7gHIKsELc4+w/42ueMg07j1Ppd8tKhuubU8kcOZk1+eFOhDX
         vqwMtfVfvvztgrSZLw8P9XLF0NRvPcK1DriJ0JtVgWGWrjOK6Q7RjJSfFYjJD6zTFA3H
         NZrFNJwepfK2GGTDF9CHb7j2AqU55h8nDOyRbPx8NUTl/nju9HgaI653UQ5QJgbSkypG
         oXmon+1JSN0V+B890QAJDkAmVTedpU/DxCoWFq46H5NAll39Qvxt1L32zX8WAtyQrQZ/
         978WvVQHVLyxtzNR7ZFCQiyxN/ETL4lImHei2A4d3bzJgmfQDea2p08hUSrlLbRGC50T
         yUjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832521; x=1798437321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        b=n4s2XU3Y09HIOxqQfqw7s7LgzUCPEy2UheihqYCzTb0O+6OAxXgRsZK9A6rZFmqbyg
         JC4RfoQ+m9kfCB4ByWmtXre44hgzgYJo40WjbDOVrZKo73YmLFsfdH6kfOMaVeB47UWv
         tanJnTZz6HVGRH8Wr3T67NekYUenRLtAeM1JWCHiGPwce/QkJl/naJ2IMH2zYKKvFcGf
         rWlaUQS2PbwbD2/vMtCtl94oK4fFISS4vgeKv8FXipRiKF9qFckVUnKU11DmEhMnROc0
         sdN3UrZkDrilF3rDN8JgwsjdMiYp5JCeCopgOLfRa+ovhwJoYffEeLMQZ57FSd47ADTK
         y0GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832521; x=1798437321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        b=fMkAbJvSqzjfVeRr6vKfEF9Fr8xQgiVuDQWPkS7z9tyBXUF9ItfKBjQOU8d0euI5t6
         DQtJu61u9WRo/JirRBEqPVMWokGiHJlyg+et7axN19P6zVtYxCetcYeSQkoj9FEkOYSv
         15LZTehf3Hs6Du4lZOkgblM2SsZl3UL/jmLZdpprGz/7tYMf9wutOEmchSPHi2g3SZzl
         djE1bt9RvWITqFR3XVHDFMa+u7A5eGj6zZtgxMO8SszFf7CzmG9z+/v+heqQlqT+g3Jg
         D/yFrQja2YhZPLUNFyK1vm/TW/AfAGEuiDd/lyPUYGa1uRShzcZ9X8eBT9lMZx2T/wrx
         mzEA==
X-Forwarded-Encrypted: i=1; AL+hErGsv0+aeTPbINhJbT8O2qGNKZtN+mPx3dp9AAs0vqGspac/Cy9uZ9mVchtxifzbCxzUgyGGAOEoQcJIXeGa@vger.kernel.org
X-Gm-Message-State: AB4q+uFwGZwwX+2v/Y2Po/0468jhO+QuqVawf0qTp8mhSeEv3PPVeERR
	LB0rCK1gT6agcJ2bfxK/ksF0J8EQlZHrwTeA+a4O4NIBeh51H7RsBrpJdw3q15r1pvFQW+Z0WVj
	GcFfohn4Mjp7IAyOY1GdRa4NiXIl94tw=
X-Gm-Gg: AZFdTZfZlNkiqqU5Gx2yWmy1UaCej4yI/4C+9K7zTz60xDjJ9Lp61bgg3VfzkX4szcn
	ycROUqpNq5q8ki0a8FJkrmUN/ltyBRoXUaUEkUa/jtVWYbZAny8197oqxw9LpBtH49ENA7AQj6g
	e1MwXY6GkEIU8Q3ocFWiIq1KQJp66m1+KGZ5FqMqX0OiOsFX1jMzbLl734MATWXpK5Li7IMXJK7
	E14Bq4QJ39410/4sJzJvzqBNVW1ScY5EioxWrAwKlvBktsIQnVzySt19SkCo49cQIpmsXkCQFT9
	EUJZ2yUO/oHxg21WMmLTZrEC6XpoKEhjWVfqHhaYSokLtbOuM/mBd2XnnlTWRZmTMsgW8KyXjVQ
	pCuIt3F0BBm+Txix/3Gx5Tg9BFo77xr5v8HT61WRfmI6bm+HQrV81frR+vtQqFa8UssKPNLSNKq
	5xSZqGvn2HXsGLTvJ9KPCCkedFDBU6ZQ8UH0kIxjLaF/+kA+Vsyyg=
X-Received: by 2002:a05:6512:3e06:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c580a2a242mr1220753e87.12.1797832520396; Sun, 20 Dec 2026
 21:55:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221012820.74133-1-evanfengff@gmail.com>
In-Reply-To: <20261221012820.74133-1-evanfengff@gmail.com>
From: Hyunchul Lee <hyc.lee@gmail.com>
Date: Mon, 21 Dec 2026 14:54:42 +0900
X-Gm-Features: Aa3M54q7_MhBcvm_PRPqY3vJsSSoDddLRQQhJULp31kieWsifFF_lMLs9ZO_pnk
Message-ID: <CANFS6bbCFJjwh0mRHTOM5ePHyXTPa8pG8y2i+06OfnozSDeyMw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 21=EC=9D=BC (=EC=9B=94) =EC=98=A4=EC=A0=84 10:28,=
 Yifan Feng <evanfengff@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
>
>   # mount -t ntfs -o windows_names /dev/vda /mnt
>   # touch /mnt/PRN
>   touch: cannot touch '/mnt/PRN': Invalid argument
>   # touch /mnt/good
>   # ln /mnt/good /mnt/PRN
>   # ls /mnt
>   PRN
>   good
>   # rm /mnt/PRN
>   rm: cannot remove '/mnt/PRN': Invalid argument
>
> Check the new name in ntfs_link() as well.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul
