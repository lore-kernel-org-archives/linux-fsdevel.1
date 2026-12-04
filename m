Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368912;
	b=o53fr36L/t4/uPjlD6AuOadCgKypFpHmsIUmcNGS3cDiVSObYKpFXATUUJb01K8VHyr1
	 v2YlMREj6ku+xOusDUV++Sfc7Gskp+2OUNGFv7XVU0lpdxqV2zbDLZblnJYfLNIqpAWLG
	 iVMrD4kHHH2RvxUbd7bW2GfPfxJjd7Kxrnx652vUcdocd3gmJHsgl3cXhmLNH5wb4zGcS
	 jx7K5l34Ij4J9IZ1/NfoxI5l69YXBWh0XSrbQNaPqS9agvrJUAk+lb0ajD6ubJ77MIXsg
	 7Qm0LkfBFsn3AFqADjxxv8m2xmSfLnTIOAnaCAtIErlBCpEqFo6vClDxFHew60poUWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
	b=TAcDrx8ms6bmnH8MG+7rKjgTg+NOe5/LS+XVfQEc6OwbytbOC/ETITHKEuEtMQ4yfxGU
	 4bqimIMGBgG3TR9lvdguMQSNTyWaHKbNdkV5JiNCWM4dd3ZLjDgsk5D7O+l/f1ZK8QSBp
	 ksLHTBHPTQt39gfH7QrXzo7Qm36iKZXWAmtp4enZMjgX5C5hPGX/Fud0ASmBA7YTivEFp
	 m0R+E1PSZFwyDDMrW8FA+3ka2sZ7tncvWrdLNeX/E775ImCr1JdfzYH6mzZa0U/2GSMRT
	 mv0ssJgKcMOrWpaGGzE/XQgAlalzJsu9LoT4P7qtskbM2x/pPle9Cb0EhhwsIMqSDhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pppi3NMi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CDE606A33A
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 07:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CDE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pppi3NMi
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-718facffeffso47104eaf.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 23:21:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796368911; cv=none;
        d=google.com; s=arc-20260327;
        b=q4m70lVTXvPg4LWMYDGdc0TTPxltiZCAwx6qd516nMBpy7O9wiSPnBeu2rAomkvCAQ
         zfmGtxnX67ZqUbK+2L0eaJ0epugtiR44DU1/EavkbVHdpB6c5GYXEQ06t5+CLo6K12Uo
         cyJdv+omekS/G7IpbaZhjEgMFKI0x8lI2ELDFFlhNtO4gOTEOfNAVBC2bo4ULFtIC0Sv
         t6JnmcNNndwGn5UYXEx7KKOMzznX+Dep4UmHuryFXtp5+eyM8zObxEcksKwVccXRpOj9
         OVqtvk7AARutFezc3+GmyVj9E7TAOsAPrBKRJN5x5xwu1I0OJbb5qoXsHOFhJGGjlwMK
         lkSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        fh=pXDTfN7JBJPNDx+TJoUkepSt/zuKiMGB0qSgDcR2ZAE=;
        b=Rxwk44xRsJgvJ3g0kn3G7ic9h3B1vJo0GO30E68eXaIjkNckYrFWfLHEkreiGoGm3k
         hg0greGY92ol027TMiaGcA6O3VNFtDNwAMdLO8EKh5X+1SMATJ9Uv3o+bxVMl6BY/5qW
         viT3FFUMftBrZkG3IsmK4bjgk28NaFXh4WhvIEsgfQPpkYHCB2dvZgJt4a3gjPqpIaWf
         tAuOdxCGjqUDTzpammIfcEUqFikq+xsLFtr2fixlXtWN0zbNC3osTWBFvMnZagi4iYmm
         j9w5qcVZ4nvQ8WdJ/BrPpqgzaCGbKCW/8GiAU2oOwkuotpASFF1dAGVCDj50CBGUieFj
         jl2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368911; x=1796973711; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        b=Pppi3NMibBwfecw8vtHsJdxGFyZdBYzxCyi/jdp8MjMAKdwUzA7Nhup6a7GY7jFMrv
         NQANCqd4hHFynes2jXGzfTK8OJYKvZz3u4w8gbtnV8yLY6Hm/TjzLs2QJ4/U9C0cLJwD
         xyGguDm591GJR3iitavhqqbw3YmhO0/vbkpYARuCb5cPEzBvj/KI4wUeQoBZ/Y3nOo7y
         HTozhlaRsBPn4Pm2+xe21QfYX4r9rVKtAkIzNIJ2Nep7L2IYljGqg0ivXiThNeN2WAxH
         AAlvQjvAPi7pSghhIaY+XhEBEzxEMzORNuoqhBbPbfS7RwC9nq5ufCP6VgjOlsB3ehKh
         saWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368911; x=1796973711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        b=DT5OL7OIZM7Kwdy/+od3X+D+CGpTAWtyidArY2Vd0GvklD6Xsh1Cvzw6Isjdbm1001
         9KAiUjHj28pivFjVO9B9VeuB7oKuEtkCay8mX4SdafDkQwyqevg9nxWRiDdHmLBmwrBx
         naQClmn8MwrbJJuACU0J+BMB/m3Xtgr+BrT1H3wVMJziUFP24tZQhSKgenhhlVYV1aXR
         97VE8HjtCtEipZb/OFDmfoTJ1wFb+vKE392a+91iZPFtrMTsm7OXbNEc0hFko3THCmfF
         F+9IMDT38Ir9lEUuzMA9ICQ+Vqx3EYO1AxK1MEGLscRDaXMOuzTWfNrUE6+0qMElNByl
         QSVw==
X-Forwarded-Encrypted: i=1; AL+hErEnoDSy3c0Hb49sdkY4VwW4A6B6+ezI9HCWY8cttSuYlsbEDKOMjLc8NAJxnDaqcuokSSBDniZq6x8iEs+P@vger.kernel.org
X-Gm-Message-State: APuU4Z+L9rM+WTSOgFAXQDeJHLvGxFZi4NQtIT6PsdMYSBRhs81PE972
	RzBUTgf8iVBDuVeHR8HVLDk4GkYGcfrmAw+8RPF5ut+Z6VS+TtDF+3/0ciT2++HETUgkvVtiWMS
	H+PM6Vd/OkfuMuI244U2YIAseSbbyPw4oeWy12qo=
X-Gm-Gg: AZFdTZfxZ23Kv/S/A+dDfC6+8pMPt+SDjbdiPgLLjb71ugAiYgOPTfNLSy5jXYNf4DB
	DBtwVghRJqP+4MzdkmLGSdZmYaOwMmunovS8iuKuMccFOME+fOzZTajZqURev2aX6/eklSdAnTI
	3STC8fgwzy0nAi+sQerLYe6XEOabw52NsYcL8MPjnEmNy7dkVyr09ayb3uTiyGQ0HhsvVzeiAGg
	UKrCJ0xFrvDJjfmGXN0naU8ZwTogvXknRvTzkwPM9XhAHpRi13IazpFqNR7OcQLYrprmDP38Pah
	tj1nxSc8I0D+LlQY7L+7SkHHkGQC2tOymOKJKjoDfAZ2bYy3wek40Nxt4cXeTg/j+6nng9JF8ij
	iX+y0nj0IA/kaCdsNeMEW1aWXJCv278QkaznouiQ6yiN+4NQ56QIDFlOwQt6KKqDpqae0P6gMTl
	OefcxUEEl0V5YaxBv/aqDXJ3ydok1rBbQt2DXDWTDVjANIzZOvQl1E
X-Received: by 2002:a05:6820:810:b0:71a:de33:922c with SMTP id
 006d021491bc7-71bf205e405mr904566eaf.45.1796368911128; Thu, 03 Dec 2026
 23:21:51 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029225856.1173-1-dennylin0707@gmail.com>
In-Reply-To: <20261029225856.1173-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:21:40 -0800
X-Gm-Features: Aa3M54oCQPAFos9hBYQbbTQUA0Wo_d3tW96EZq-mZdSAGK9_Ge0m51PWVemy_zk
Message-ID: <CAGEkeHfdA-nBfEXQyy5K463N2Q1xXwfnQBrz6Vrw2_1CAOcTuw@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: preserve colons in volume labels
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, xfcyhuang@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Thu, Oct 29, 2026 at 3:58 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> With the ads mount option enabled, ntfs_nls_to_utf16() replaces an
> interior colon with NUL. ntfs_set_label() restores the full length, but
> does not restore the overwritten character before writing ATTR_LABEL.
>
> For example, xfs_io -c 'label -s Backup:2026' succeeds on an NTFS3 mount,
> but the label becomes "Backup" after unmounting and mounting it again.

Gentle ping. This applies on top of the symlink target fix, which adds
the parse_ads argument:
https://lore.kernel.org/ntfs3/20261029203457.59990-1-dennylin0707@gmail.com/

Could this be picked up?

Thanks,
Hungyu
