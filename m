Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657887;
	b=XZH5WS9+R5P3vVpa4l9VJvjnkj1HLLQjpjWEBZL1rCnW3NKr1Q2OvDCFr3z/bdSkU4fW
	 CB4beMALCA8ioXCiVmP8jtmAP4+3ARRDLGelK+vZDXfafryBhun8VBG0P6lnOdpbvGyOp
	 tHDIK2VTIag3irubfBTfLJwmiY/djnH3Z33x5Xkm1Kc9Gvjq8Zj81+eHVcqrkn7FSVtF/
	 JnFoKn89yufyfQUdCXJNW9476nOtAXCZ3NTvNlJWMUeTsgrVVvwyEDNWeSc/rukrqBL2F
	 l/sYJvM5OehTgHZsjwLxSi2FOjhdPYZFdG9JDK8BhaiqS2rfsvRTxTXwvU8F2hvLaOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yFydI2z4fAS8bFZ1DKiKS1EsN3UEg8G67TvxVpwHS50=;
	b=41Xey+U4kzLbFAwiGKlP1FeSu+wAPLymmyRXeXauJaZ+FUHcRMjECKtZ87K2N/dqlQd3
	 toitctLkx6AQf4MR5A/fdVaFTpCEbobdtiqX7RLB/jOe8X3EPoS9N/Ml6oCn40P6sM8S1
	 wukJxt+RBaG1Od8G9Rl/4HPpkacU2HdHcqnoDf6i6JY9F+/4KpSwBSz+hcHYFme2fk+IS
	 T5IMdZEWvAHpIjlGpfDf6Nw+BCwW6sQpPdY8yy5a04697C7DnjspNbWapfFZX30Ym/LTJ
	 R/+gxz9RNQWfDpeiAH0LAgaf/SrTOS3OQoZRXpBrwai1zVnfy8RNUYQP1MEsUV5QWaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=QqVWGoo4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E0C606A33A
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 15:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E0C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=QqVWGoo4
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d253bb28so35355726d6.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 07:38:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657886; cv=none;
        d=google.com; s=arc-20260327;
        b=IUeCMFZp8AFbGyixIL+03WTPqz9t4AdSHA006SoBrcb98sP9QUXoRfpAGEl2DBzloT
         gK0272JWnUYbkC8Ze9JT+cSa7b86z7UaFz+Dpq+pPYxn374w3lk0CV26y8qTiCAqb8PL
         ZdC/hA9hF66mx7sT8bov8XE/891nI5OZ5w/3Nadu61SZukA3QOUq4sYV2VEmDTFDhEy9
         bmYokWIYd5+r2X/s8ioLpztXtwTHHdZ/87AnFN2RjZVvazYF2avCURbd/k1BxaTHmE9h
         TkANo1FxB87dEtLcysns1CjBDE56vrpiYcgjMr1x8/7TNkJCgi6IIUFkVVbOeK9FYP4H
         g8iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yFydI2z4fAS8bFZ1DKiKS1EsN3UEg8G67TvxVpwHS50=;
        fh=1Cz1xEbHP/H1KkD3/z3lLHotLBGcaJuV8BHAFl/XfYM=;
        b=s2Mgt0jSYivJOUkb3N/2FbcMgwXV5dUiBxjsB1MU3LIhOxTWZKc41H3YbKg32EUckv
         U+56blTx5APdSvzA3PFaz45zVZkuPGE5TR8gHhM0YBzUw5dEKS/eo751owR+EqDYz7wT
         +jdr++JfczpyyvC5dSv8ut2HLZDRKyrO5uIblsbdSxNOI4nIQvOJCuavVo9wLb274PkZ
         ySeYr4uflIugdF/xvfYDfmEZW5JYy44IAwxa11897dEJPsgbFDPpqnOFHbdQtsHBMivu
         Urmgz73g3dO2UaDjOQ953MaO/UrgtNOSxGVNayTzwQpz6m006ptzS0vv8VUPYheofLzy
         c1LQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796657886; x=1797262686; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFydI2z4fAS8bFZ1DKiKS1EsN3UEg8G67TvxVpwHS50=;
        b=QqVWGoo4B9BAWQ7n6E6IP6QXNmAEl2lEShNRE2BAskxfuNGa767fKFNne2GCJxstLr
         n6lEIQBlkhEbaxIyJfmqbY+as0bpVZ4GgbR3jLRbNLYhDgU55BtBeY6Gfoq8CA0eNsOD
         PfdkvLlD7NmRI8aamFQFCeKejBJyRNEVlinis=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657886; x=1797262686;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFydI2z4fAS8bFZ1DKiKS1EsN3UEg8G67TvxVpwHS50=;
        b=hz/827RSMildd76KoxBvzYFHYc1yCk9KqzcjHkSv+Iu+H8CX4AzjcRfFU0C2CDIb8/
         5XC2uLnRkFFCNRi4pK1nMIa4EalFvhhZsMQN7ZYsfYHmY+nU55PCcsJyWj1cmyYspEkq
         tlEY1yLsy4Y/qKOb483g+fCsqseJj5xIMXP2iBpCE7hhDEEqOUNDAng/L6ngMWktFfRi
         x0DgHItnF9yCsW4rctTPWrTr9a2PpMdjGh10G6CaPCdJbhXYLmeeHGGlWqDBR10Z3KZg
         28iVTP2T0feMoX1WuZIUO+V5uCfYg8qyWiy6UVa5rKcN5WH1pySyGxvSmvxDryCQeSxW
         V53A==
X-Forwarded-Encrypted: i=1; AL+hErE8bXosWsBzCQuJe/vY0f0rzabp/KzFzvsW69pr5LxaBS9DoZtF9U2QQxKfK369sIDLJPcB0DP6LUYnDsln@vger.kernel.org
X-Gm-Message-State: AB4q+uF4IHJkhDs+VImZoZXpkUsb3GJ3WXLVLxuF2Y41LeioCOdKYTt/
	L+w9k3D09JRlW0QyxWKq8GqJcAukMAF76+skF+yTWyavsKLzQRUgCb7fiM2sA3hIcYupyA+FSF+
	EM1FuCdX2xrwqeT7EpB4Xm1hdN4zqGKTNRXDP9azuqA==
X-Gm-Gg: AZFdTZc7nsH4rUCgxQlqoJylhW/p5zUW5E1VUYE3XD8pwkQQxARjnh0UVXqIE4GEMLe
	LWfUMweI2tHivR3V9wpu2PskkgKDKGKzQfo4NWByYLQGHMU6VfPXg5Tw9WRmfJ37d6lS4fB2Si5
	1wReRRAAYxiLcR4itUCW+mb6BPjqbJFz2zqkdFEbqr1PW8Cdx6c301o6oj1DWga3mSy9Xol7YDX
	sz9+C04m630L/aE7tEthgcNBTE998Mcf0EHdq1CZUOSBnRkXguFm/z6JskAcFFzrWUmsj9Ejq85
	fw1wN3Xh1xuIcW7bUJ9+BQIesXGDOpfybj0CNXh5DGjn1+iyuBJ/ppiLqO/sXgSrhh+qcgbFerL
	ocX8VYwBhRVmkb14dkpWZ4QxEx+D9eNv+sFPZcRxOHXcapHHuGd6H8MCAEhk+vZnHQRgQ
X-Received: by 2002:a05:6214:838e:10b0:923:adc4:d0e8 with SMTP id
 6a1803df08f44-923adc4d19bmr14305066d6.50.1796657885568; Mon, 07 Dec 2026
 07:38:05 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203175501.288404-1-amir73il@gmail.com>
In-Reply-To: <20261203175501.288404-1-amir73il@gmail.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 7 Dec 2026 16:37:54 +0100
X-Gm-Features: Aa3M54qF663Mm8QF7zv4ndMLk1zQyiBdt1cSBaKV87JWDVN3wdaSyOJJOn845BQ
Message-ID: <CAJfpegtMmYq8Tn1XLOkQwRXJf0HFW9FfK=iAbWd7s2gCKK_FsQ@mail.gmail.com>
Subject: Re: [PATCH] fuse: refuse kernel-internal files as passthrough backing files
To: Amir Goldstein <amir73il@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, Lorenzo Stoakes <ljs@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Dominik Maier <dmnk@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:55, Amir Goldstein <amir73il@gmail.com> wrote:
>
> The fuse server can register a regular file on a filesystem that only the
> kernel mounts, such as a memfd, as a backing file. Such files were never
> meant to be passthrough backing files, and some come with semantics of
> their own, such as memfd seals, which passthrough does not respect.
>
> Refuse files on filesystems mounted with SB_KERNMOUNT, as is done for
> files on pseudo filesystems.
>
> A fuse server that wants to keep the data of its backing files in memory
> can create them with O_TMPFILE on a tmpfs that it mounts. Such files
> cannot be sealed.

Applied, thanks.

Miklos
