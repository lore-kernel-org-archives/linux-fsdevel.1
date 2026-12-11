Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994369;
	b=MeYDGDiTWV2OkmezKrO3C63RJEDpA6WiDmDSGc9chKPjJTqHseRXyOC1tW+cXtT6SeMq
	 TCta3KdG4XVsJCH1vz60krTytlaMtZFQaTnCopPLtMFinTDolGx3JwB4UJ9uc8/IrhrWX
	 WGi1c9pgxd9dL8ASka0KuWnoYox7BKZ8usoUhMaqaSW/XYuL5+E1Co+e5fVJh/uOZbGl+
	 WH6Sa2JDZdBflPuwCo5XSGsNP/4PRvoVlyb1pFHakFR/D1NcLnXkOVmKFy460wuTrZFZk
	 hXNZUhKnQDb3BCDQwGCn3EXQXmCGVVwp4kKDE9wyVEdxYq6ABf8lOOJtTm3wpF60nLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
	b=Y8odN61tr/2cQj3MMD2ajtrhVdgITDKozY/rTqUoyFkUJv6W7AOxarF8bjtJsszR21OO
	 lFRgvQkE2GfJY44kMtDBF7/zlp+qGTO3rTBoo1Pw7PNsaczB7ueau4B+MK67YGC1WnpO/
	 pxK709KtQpuZc54TEhJZI7je+Da+0YAiixyO9k9ntE9S225aUuAGjnN6r85XITAfm+qFG
	 JeXXvTNfhzHhhNP8GcbTvlyLBDCV73D6nxFNSrkoCelkHz6Ju7Gsy2ve1IcVGhHFONdKE
	 YcbiRsxJLxMCCPYv0vPJKk0Rg8kP+2obTjOW7BoFGUh7M6x1PECEviXTnVOsFX0DU8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sw3Pykz6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01829606A325
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01829606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sw3Pykz6
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db23d8892so715831d50.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 05:06:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994368; cv=none;
        d=google.com; s=arc-20260327;
        b=jw+tWe5slEf73wG+VRkoWpIc5UbQUkZhsYaSqVhbTCbmNoXDms/1VkNVY3Q8E07nih
         YudScW8lscOuI6L9uvLlux8XS/9w5Rm3HVeo+nHxITLFri91qMer/5j/NnCailJSRzHU
         yya54S04abmy/gJuaSB9R6TEm7rjxs/C7//v+OULkpxmLiOmeKt4KDogATO2wQNJiew1
         7g6BPMjK69DdLoamXVW1zLzDy8WBGJPruTcBBTEFWjR5fskg5xsxy+oP5EhZ40ckXtY6
         oKpj1LspNp0gs5L4V+F2MOS7TZRyneSUS02FVwjpMZAKggwzLuGu+hQxFVZSkAh/tUKR
         otuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        fh=cQVp1fLi7UNNpfVQ0m83v741HeBp4tvxy4fJ35AkcAw=;
        b=tDXZQWbBA74ki4npwayrASrBXxipmKKF6WYautjhLe1axG7o/9NYSknkeX7KnNj3ef
         6Cl7D026tP3fqe29AJKNLvx+XhYYGIwC3uOUT1GvgVDCh2DU3UZ/OHvwyj5iMxFcbXkE
         FOjScHKT4tYLeJ/mXmkQYaR4XliWTrTPm6NvqKTgcLYm82lozIth3oKwf+9PZz84TyVN
         1Bon8H++0/e9eRA64eiz3MwhL+CSCQjAgHM4DEX5o89eYj70hYVIV1KXQg/h3RQv0NdN
         ZkpPIchrUI5LA3t4aXvuBKlqU+8uMvo4N57FfsHNSAnMKk4YyhdfRSTBGWNumYxggDEH
         G3vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994368; x=1797599168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        b=Sw3Pykz6/T21nvplUyEwljF5F6KNXz6icEtskG3KzKeBXe/q5tZwOAZWazscAty1PO
         hubTJmalyG16VqlZgiQqNFrH8pYqV9skbaZkyN/Z05pgRw0ARxnZTrKWEBTtGxReD8+x
         mV9ImqS3iWe9LeYZfSi+Dy0Kc9zFpemSt/sL0I3M+rJ/LecbjJRo4ogCGgMOgeShQE18
         CcGJIfXZaeSr6QsvOaGuiwAAzpmnEEw3/HxLwexZxwjKxM47FzuVj1rbmNPwjjzavM1S
         qic7PvDuzLro+SJVG3/wJLwhD/6ij+wY7Sv42PxfavSIrugg6dm779OKp3ODW80WHWLY
         3v6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994368; x=1797599168;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        b=To5B1S7r9VXHM8J8b1S+zBuNz8PCRpNd1uTzu8Jc3n9DPQUwLAwPgD/M0q1qT5nC+r
         5E//iS2rxM1LwzX4ajMgdf7swtbVhqJc1Hju0XhFxE28ua4t1D6iRfpbOBo33GmB6Hnv
         KPNpEM7413O/3I8n1Ht1djtIBR/DvnA1+QiTee6pesbCI01YWuNrGQJRivp8oNmHebQE
         n5kVtiUFzuL6YXipY1OPcm95lNGBN+5jVy8tAViTvl0DFO+oBXWyuWPt70CSUmpTeWbf
         R7GLsIAEAwXpJE986fs127u3D59q1YN+QqhfKiIMCWqhDatjsEbThMnztRI/tC2OpPP3
         vL6Q==
X-Forwarded-Encrypted: i=1; AL+hErG9LQICQbZtQR8DRvzgX9xOvhS8KJqAMSaSHtNNwmfEUYelJ3Gcr9I2JVVVBSOGm2mqHjGAoHW1kZOT2TAN@vger.kernel.org
X-Gm-Message-State: AB4q+uGtYbJ/D1hNJeNlPYJ/HAEWYP/hVOoY+asM3peZqnyPITraYitz
	w1ykoKjz+5g0DitG8ha5eJYRplU7vLAFUTSSW13LFi0Vh/++3dG9k/jM+CsYuXBruESvw6q6uRZ
	+IA8KtAEOUHugzsq9DK29SW7dZmnJav0=
X-Gm-Gg: AZFdTZdZ6uvreILneonmVybO2VVOQEnvdmV4TrcHqSMyuOJhRwAdSNfMqInqn/MKc+Z
	aFaSwYL8wyHG9T2xPT16XFL5yRqfIwnXroDtmcTtUWPuP5CnUDnmc5qAHWatL0angg7njjiobyl
	YR3EqYjlSFuADsMsLoldxOiJWm7zVk3e++Ebisa+EJNvLQUbQDxD8uBd624YyIrQm2bV9HQF+dE
	xw60hADSXJI+eXxrqWC8MsbLoaQQW049uXZW/fog1koI6TpYVh22YOzHDgQlnCn01nKHledhKjF
	JAO0oXUpLWhYdpI+UQSOOrspNfiFVh3k7tphq+zaxxzNqBC64jdZMJFxQABJ4fBurDwOiXfBs29
	HDfq0mS6e69189ECBsUg7rziloh8cQH2VPtqe+8f6pCZ/cuxoUTFDq/4bjJM=
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id
 956f58d0204a3-680500aa1a8mr2208948d50.32.1796994367701; Fri, 11 Dec 2026
 05:06:07 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
 <20261210140734.994655-2-a.s.protopopov@gmail.com> <sashiko-outbox-261260@kernel.org>
In-Reply-To: <sashiko-outbox-261260@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 11 Dec 2026 14:05:55 +0100
X-Gm-Features: Aa3M54ohLTyf6AddTCQjb1g624IXfKVK5qZRGvTaZEbefbylxpyraIux3ssaTXQ
Message-ID: <CAGn_ityq62BLnTtafE51bHNAY1+Xd10VVeUdhNFnALLFFrTthA@mail.gmail.com>
Subject: Re: [PATCH vfs.bpf 1/3] bpf: Let sleepable LSM programs read xattrs
 on more hooks
To: sashiko-reviews@lists.linux.dev, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Bpf-side sashiko found some issues.

These will be fixed for the next version:

> - [Medium] bpf: bpf_fs_kfuncs_filter() breaks non-sleepable LSM async
>   callbacks
> - [Low] bpf: bpf_lsm_func_proto() needlessly blocks non-sleepable
>   bpf_get_stack()

The 'High' all seem to be pre-exisisting, and we need to address them
as a follow-up in a more general approach, as was asked by Christian
in other thread in bpf list. (The "read-only hooks" added in this
series remove the deadlocks which a program on the hook causes by
itself.)

> - [High] bpf: eCryptfs xattr reads deadlock on newly sleepable LSM hooks
> - [High] bpf: overlayfs xattr reads bypass read_only_lsm_hooks via
>   inode_getxattr
> - [High] bpf: read-only LSM hooks leave bpf_copy_from_user*() unfiltered
> [...]

Cut off the full output, it can be found here:

> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140734.99=
4655-1-a.s.protopopov@gmail.com?part=3D1
