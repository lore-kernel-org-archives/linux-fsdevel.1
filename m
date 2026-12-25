Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798241159;
	b=oOG2SEDY3XeEOiIKyslg1sFKEvQFQtPMhIRq++Y4/Ox1geBiPQJBXcz68iUfHdeXMD5C
	 Kwq6HXlvdpsobQc+Nxm+Ul5A8FPGpqEVEU1OO6AgfnlC6xTfG/ryBi/Tyz+jA6Ioqvzcp
	 /TfxHgbw7BzO/I5Q7mVP+5vdzLsEyrxpC5iYeEZQVTAz3QOQzYILAaUUmKbhJYpyzarzU
	 /qTPN1JZA3IW3h+Yp1Baw8jcm2856EUcyC0L0jtd+Y9z1yIP0SGmJOpc7T0BZIg+bIgAR
	 QoLrtO65vRNVNbRm78/IyLrEHVSnMrUsJfzeaBNdZMOw4aFaCGY6cQktEh0xCzQFvuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
	b=J0gBKSPXa7+IjMjt0tYcLYhIswTe4cV29IVPi1SIi+f7cFb50KbhCJndBHeXcZz/Juxc
	 adlpIELviTdlX79OTaOZRniDAlvPC8RJRyURRfpWmcqbzGnTi0lHrQwSfY5lFs5D9Rql9
	 Y+CPrs1PcY/dIMkt82OWiHZfSu5F/Ijwv3d/itFRrl7qAyusp/J55CULMrwYfSaBmpPq5
	 5Mr1XnUbkyenAGBsSjOSUeu0rRZcQGpvTXVZWy3t0MSHUxM+PRcyOeD4SPWgQxQ+TP5Eh
	 3VOJJioEjeSPh2+TmIBKZfKUdhHpD8Kc5Qqr5iD4+L/DPz5vBBqTtYH/o1r2nJneZJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=YhvPwW55;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746FC606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 23:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=YhvPwW55
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b90daf44d5so35894047b3.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 15:25:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798241153; cv=none;
        d=google.com; s=arc-20260327;
        b=Pcg32ps0RBX8Wx3sTh03JgtUTQLcuyDLjlRPKSXdltcDxq34izhpwns+xMy5EH18mo
         z8chl/4zU1NwXnL0FKopo1iqO7IPwNN3s7jk80gn8HgOYygqNt9w5thN9i+hmxvtB1k1
         p2jMA+K9IRrTamVWurA/8guO1PddQLnEygdMRBM1GUHpsPQngAAZf2ZAMVq5FD2yKaaZ
         Yzzsj2UhFfhr3yOtcveATphHEUdM16sr2A3RlZfKqyIrWYEdQD4yhfC3Repn8v9RtBlm
         kPGoQblqQI55DxgbGOB/hZ/tyWiyaBYcgDj6rSrX9/CBckOv02vq53lQhyiTIUANvXkO
         WP/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        fh=Tjw7dxJsOcEe5EadtlKFA6lBd1HNrDvGgvS3EUkWWco=;
        b=HSs30EjN0yi3BZvN7dFSI/dGOrq36u0oaQS7oQ5zEdIgHBbs1KZfzYQdbdaAXyeB7E
         s8Rsv6GYfJp50S8UfQaU/UGgp84S8o42gwTEE0IIpUhYpf8IeQMXSKdvxsYjAem3ldsh
         iSUAhqv25HTgPPZCTNiwr5jDezkcQQEsOmA7K3GpCm58dUnY41f9/WiLyqhbPCZa0Tpp
         mj/n56JRWkoiCF4p/ptS4zKwlkz2z0X0VW2Eopeko+vYP+Czz5CHcACNy4tY7X3s8hJX
         PkF898QeVB/PDY5i+hMIyx2fVlLW56gFzZK8PwRwriM1P+tcyWusZZJiIo1zE62pJ2lz
         RpLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798241153; x=1798845953; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        b=YhvPwW55YH3RDdlJ5xtDCWTeCSyf+umS3Aue2CEQAY//Q/CX3FpXjNPv9I9Kee2lWp
         FcTEQJtmwbe3Ac0Ajf4aCaCh3sgYyn1D/8Mr3Z+CIZQQaR+ukt357nnVNtutip+aU6BD
         ws7TdPfCGU6ye0lWtyAsM4DPgydAnupkNCuTzo3j6XUtWukvkoBqKSXTA8rBjdaXrsyb
         0L2Y8bq5kS9YrIk1qBeLeLhGBXpZG4rwIOpkdUUXg5g60Tm/uVKTdUiPWiUzaYLM1pw5
         6pyAmWEmECg/4eUpgSSpx6DTDda+i9je0KVUtId1/lvbOFEDKuD9ZnuepscvhpqZxDHh
         3B4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241153; x=1798845953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        b=UJ5ZuJ8WUS8oGxpe7pxxmAAJgmfydv990gpeRHe3Lbi68MJm32HO2ooamsYF1gFLPJ
         211DHSQ17Q4SllGIJIoYeEadsMNMkxLCnk5VDaiqqxM+Dw8lLvIbDpiYiQS7sN+w4phf
         KItb9D09EXWpJ1bj3d+rU4Q9aU0BKo1zxgt5JV/JechnJawI7/oj2iEAW23pwUI3rUyj
         TIgniIWIHxlHUCv6uLthNbo6/WujyeYuyU+UBNPsHe82OxJRL9o/fKZRw9L4L63M/Zxh
         UgJtMdVLQVnUABWdto13WJamLvWTNYK1+A4hIhyh1JQy7l2lyIbuYGHuk98npWMakh84
         TkPg==
X-Forwarded-Encrypted: i=1; AL+hErHKbZ48JetoKLICco5uArX7dHUJ3IXLghCU3zx8WVXVSbd1dcW2CJtKtmD067t0E+ng7vZKiJ/DPXubeqnK@vger.kernel.org
X-Gm-Message-State: AB4q+uG7YrRf0twWzZlSEb7XBC66XgCzDUaOCtHP7fwGOPOI327PCI+a
	TzEmzMDri4LVxZ+ZT3Cz+QEKI2G6u+4mh77/q5LzD0q2xHqBjNDdmPweRBbSaFxBwu8CzMjcoNK
	oBtHn2KJcJxb44ZbxRmweNkjM8skdCg+7nm13uwFi/g==
X-Gm-Gg: AZFdTZchRIEtbiRRPHp01hz08fV3GTLXzHm0ltjhBPHQz0FbvSXdzZ7L1qmTGlzzcB3
	bT8aFB6gTG8zHx6GN9b+VUzbcElHQvQORyNQds08OweN9R9RoI97PdgUFkLKoiF4CcGOqa/wm2P
	QmWzf7ilqrPttsqiH3+2jAzXI4UYUpOkkbh1GTZU6mZ8UrrL6vknmeWAzXI7IXboAl1yeUh1qDB
	2jkvFYFk2PG7vGUzEjT/SnRkO19MVMqrHqzuzqr49FhFJ4+3NEEsxzUngeH6zpENBTQrGTK0nml
	W4f7UFKIxE2kcKRbyLZr5hEVOyQZj9je4qxE03d35i2Hf+KX03a0nUeqjYz6bFUpzWlKrR5uicU
	oE6kmDMqSXVSbXAiiNi1Fs5o8W7RztRtfy1DyIMCDGoQRI20Ck13sScyMw0+0WAdo2OMLY8ZzOn
	bnAQu00eVE8JQzKW8=
X-Received: by 2002:a05:690c:9988:b0:8b9:318f:b095 with SMTP id
 00721157ae682-8b9318fb4e0mr29125827b3.57.1798241153366; Fri, 25 Dec 2026
 15:25:53 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-samridh-virtiofs-submount-release-v2-1-9066c8b75b0f@modal.com>
 <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
In-Reply-To: <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
From: Fnu Samridh <samridh@modal.com>
Date: Fri, 25 Dec 2026 18:25:42 -0500
X-Gm-Features: Aa3M54p40hM6w2OyTGUdkRtdUWkIHrILDon8ru8BcZFvLQ7NKxPH87hgwvDoHJc
Message-ID: <CAKyepcTKRAOWxtzyyo22DqTXFEdGCZ_AzT5-0U79caSVxMcegg@mail.gmail.com>
Subject: Re: [PATCH v2] virtiofs: wait for pending release requests on
 submount unmount
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>, German Maglione <gmaglione@redhat.com>, 
	Vivek Goyal <vgoyal@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Greg Kurz <gkurz@redhat.com>, Zhihao Cheng <chengzhihao1@huawei.com>, fuse-devel@lists.linux.dev, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> A normal close with ff->count == 1 sends RELEASE here should not
> be counted.

Ah right, I missed that. Will change it in v3.

> For virtiofs, asynchronous completion paths such as readahead and writeback
> should also be modified to call fuse_file_put synchronously.

I tried this but got a deadlock. The RELEASE is sent from
virtio_fs_requests_done_work() and then waits for a reply that needs the
same work to run. Setting may_block for those requests fixes it for me.
Is that what you mean? If so I'll add it to v3 as a second patch.

Thanks for the review
Samridh
