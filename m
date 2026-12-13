Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122099;
	b=H1qDXVYp0js8ottNBlrcWZt3G+Fo/BL9XfILanX743uR4VQgOzxhmRHhDQFM5mfLwzMD
	 OBLwP8CvladGj9S3EFnFo/wCQ0l7TmdKgyEF621PAqBIDrPg2AcrW0Qg66Nxg7It1sBU7
	 lM+aHxJGl/sDQ2Nrx9PLUxB/NY3G94axGUkJRzUIygtMhLLYD0Wg1ty/P266RosHAk4aj
	 RiiDfARjU9FvXgvC0m2cX45CinTBLeOtkLSbXa+dlyanifkrUu9rjOD+31vj/zXWA+Ui5
	 nDJReUVHCKeaf3s1IrmHJRxeWsxQG5HN+zcNFwy5JSKemH9c3DSy2Zu9xKnGb0gbMog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
	b=xUJ5rJrMFZ7iUpogb+bd8DlERrT0wpY+xsXCV6IXejaNHkFfdzgd5ygsoTKo5SISD4wJ
	 cQpPC9tYf/seveua/Lnvh3ROGkgAxk8ei5HSYZAxLZ6l9eT351yuLBMb91beo7T/zm3xu
	 O7Wal40HUGfNCCZ6QfINA0LNmQNrXs+uxcghfdoJ12TiqrCsiFoH+TMiosIQZc0GKiDv7
	 V3QFdg/LMHzl0+qxHZXMTN8oGX6H+fBUS8MgmfYbeB/ia0vUdgVHh1iOy/XgK+BcVYZEL
	 p335WYbdqPDJMU8xOYWynHgssEBn+HZaiTxGjgXdzIfpweKrDFSligjm0A89X+HEKQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o9/FpeV4";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C99C606A338
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 00:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C99C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9/FpeV4
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5272b99fabso309397666b.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 16:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122097; x=1797726897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
        b=o9/FpeV4BfkKw1NUQE4kdZiBiMqJRkK+sjkGTGo5GIOyNW/elaidCejp8jo5g7thM6
         zSk525U3G5XjHAa6xF09sLOHeIOTzK0u6yDydEns7jw1lwflrHFA74b7WOyu1FQzbH6c
         mevII3zLt23GPe/TZOAJf4oR/byOWcfT7FMCQQnYtSlIFe3jjCbFvrkZh94AUujrT6RC
         snEzRa49EWsvhBjDJ6q9IuYrRdTr0k1gzROEVDmDlLKI7I/sX8CQrkPLmrv3Mxb32WQL
         igaGjqYHpC57Kdt4NVRMNXSKrZJQZfueuKcJ4kqVMvoYHjy2WN9UTKycEQhyUfWTby8D
         gzug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122097; x=1797726897;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
        b=WHlteho3b4dN/tFs1sAvrv81uJmwwmbIm8UZeZpinNchFPHYlSlWWpAsRiE/a5f/n3
         byXDhkwogNbGeVGRCNrW3Ppvs3+7SQ9Wp5Wqu9LDwQZ/33khjM7Bmtum9r8EPE+QNbk1
         XVxY5lu2XJQI9BW1Q6W0RgUjMIEy91qaKujHOlbRUcxdrUCepH2KvuszHYyqZpwdfSe5
         vZmFh7wM56ufVLLgnzgdhaEwvtxNrd6mJHjwTxQQc1WIlhbR1WpMWBUrSduUyaBj7PQd
         lvP1ZrrVJTekVC0hWyVuHZQWVk46ifLTgPcaob78s59ZmlwRP190uUdEGjwEF5o0+Gu8
         rheg==
X-Forwarded-Encrypted: i=1; AL+hErF/Mcd+6tEbzLnGsCuT/eZ+1pAeu962g8E3tXGfJJoiVZCtti7/Y02SOL5/iiUfpshR2HD7Y4gEAaKzKPKf@vger.kernel.org
X-Gm-Message-State: AB4q+uHaUelaoJ0kJZkTyZdZzu1Qu4lOyVBs4GWxj9GPlA5IeZrCSWDz
	SUd6pP0h/yWWbpMSoqTuOrf+HN76oz0tMhGQjK4CXqkKovmfE8Xf2cOH
X-Gm-Gg: AZFdTZdO7Jeyh12kKR8d3drdD4FB3vCQmnXnea4x/4R+aoGRvHMscI3uz8tnIUDBFhu
	eptuqjB7yPbrAnXy9/DbBoI7CIjxkH5xTchNnjxJPnumDBG4K800DlqwNQPruUsfyR4Q3S+VrBO
	5fDzSu+h1skyHXvSjtoa+23IsPew8nCylzxVSk20f4bdqmFLna/vsi57a4bCfZinKCet5KFGLcU
	vmDXXYpZtCh0zDGuw17cM/Cd2owpryy7M6hl2LNHACw/SohOGul3P+tQWti0WMBKsx5263V5A+q
	H4sdZ2MC2wq/J8ZTqK1QPXkcdDAKZVWY9NG6KXMsXBOrNZuSxVZLYCL+No6MSyQC0x/TrHdaZgF
	GgqGIokHO+aYj9OWdA+O2gQYIJRwR9BMftGdfqM4Q6Ie4+viy3H2TSET/jcRQkr/GAafW0y9ojb
	Ewm/vBEz6DPIQHBGJW5TLPbtM0+/zHIMavfX8LOGmZdCWjC88RF8ZrKwVbME/jC1a6xjeJrKISj
	DaTH+wN6heYMiFDiF5KVHmiD9awo6osd1fetcUhZvHUAAJSjAcPmjskUUlj7YYxcfhjwiPvBjRp
	LwDwFJ3zsNhiorrF0DuaiG61YAnftVD6KR/NiqdbiadrROmU9zQ24E+u1xKjohVJ2IcsSY2des7
	tqg==
X-Received: by 2002:a17:907:8511:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c55ed8da033mr154697966b.3.1797122097355;
        Sat, 12 Dec 2026 16:34:57 -0800 (PST)
Received: from ehlo.thunderbird.net ([194.48.141.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68b5sm9799466b.51.2026.12.12.16.34.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:34:56 -0800 (PST)
Date: Sun, 13 Dec 2026 03:34:52 +0300
From: test <svechnikovstanislav8@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
CC: almaz.alexandrovich@paragon-software.com, ntfs3@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 zhanxusheng@xiaomi.com, Jonathan Pitre <jakeld@gmail.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_fs/ntfs3=3A_accept_=24BadCl?=
 =?US-ASCII?Q?us=3A=24Bad_one_cluster_past_volume_end?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
References: <20261210195757.9654-1-svechnikovstanislav8@gmail.com> <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
Message-ID: <E6A7D503-B7CD-491B-BBC8-ED3CF43CBB66@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



12 =D0=B4=D0=B5=D0=BA=D0=B0=D0=B1=D1=80=D1=8F 2026 =D0=B3=2E 15:04:01 GMT+=
03:00, Zhan Xusheng <zhanxusheng1024@gmail=2Ecom> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>Hi Stanislav,
>
>On Thu, Dec 10, 2026 at 10:57:57PM +0300, Svechnikov Stanislav wrote:
>> Allow the one-cluster overshoot for the $BadClus:$Bad stream only=2E  A=
ll
>> other attributes keep the strict volume boundary checks=2E
>
>Jonathan Pitre reported this in [1], and I sent a fix in [2] that
>relaxes the bound for all attributes=2E  Yours is narrower, so I would
>rather see it applied than mine=2E  A v2 could carry:
>
>Reported-by: Jonathan Pitre <jakeld@gmail=2Ecom>
>Closes: https://lore=2Ekernel=2Eorg/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U=
_L6T7V5Y+FNNHaGUNQ@mail=2Egmail=2Ecom/
>
>Tested on 6ad211033e3e with 64K-cluster images of 4095 whole clusters
>and $Bad forged in $MFT and $MFTMirr:
>
>  $Bad covers      before     after
>  4095 clusters    mounts     mounts
>  4096 clusters    -EINVAL    mounts, write and remount work
>  4097 clusters    -EINVAL    -EINVAL
>
>Tested-by: Zhan Xusheng <zhanxusheng@xiaomi=2Ecom>
>
>[1] https://lore=2Ekernel=2Eorg/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T=
7V5Y+FNNHaGUNQ@mail=2Egmail=2Ecom/
>[2] https://lore=2Ekernel=2Eorg/all/20261119070319=2E3803611-1-zhanxushen=
g1024@gmail=2Ecom/
>
>Thanks,
>Zhan Xusheng






Hi Zhan,

Thanks for testing and for the pointers=2E I sent v2 with the
Reported-by/Closes tags and your Tested-by, and kept the original
bitmap-based limit for all attributes other than $BadClus:$Bad=2E

v2: https://www=2Espinics=2Enet/lists/ntfs3/msg06043=2Ehtml

Thanks,
Stanislav
