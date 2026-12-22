Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982324;
	b=y14AePm4a2Ns8VW2Cpu53xt1CNqGd26Cn/+o6r+FbRI17w7RhIX5nfaD4nsiFeglKW3j
	 RnveGnjF1jBdcQQTA3RGYpsu/+YdhfMFI1pMQNZflaPGq3cN580ymPPPHEF6bHycE6k4y
	 mSn9bbPWZrLmXNI/YeFgT4Iew7fbg6VITkBGGRS8NhdiayqslDYPLbsJ2gHkaPh1noUAW
	 ownQxsdslPYknWJpBgdW0Z/XIHAUz3cxXF4uYrwHRO/67Qnrd6npvToIS9t20Y3oo/ILR
	 qDFzcYqK+B6rZuRmznWMX9LMYI55uOiOyENKqgW66WHJvvOWk76iSuyZGvbOoSvYr7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
	b=VW6zbeCAEVjQRLgwvBw/DKLyHp0sVucg91mOFbjTXUreFjr9/1S//zD0rUXxiABckiWL
	 IAj7dNozNxrGSzeuXyPUB1arzPyO3QARlGNahnc8ioBTLkcxDJFAKrfAYnsiVJ6hhC4YT
	 Ayn8/XA+6IsS5iKLA1Ypk1kI9l3j6iMYtB1r2qZhWoaVrEAUd+8kNSRfRos1bsleUBBGZ
	 O9OQz6CcdKN8KfDcd1Ph5czTEy+GR1r6+Ry99BiSndYylcR3O4+osDQY5RBo30/0T1SaU
	 jrq6ckk7Hh2jhCyRkR5NqL63MvgyTCYPFwMDRp8xcVNBiNVnyhCSZE80uqfZtnZLRIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foelzuFm;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5215606A334
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 23:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5215606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foelzuFm
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-923e1902276so10165156d6.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 15:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797982323; x=1798587123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
        b=foelzuFmFeMhasKR8MrIXhZ31+ivhjpjPV9ayCNVfmLftc95zky2o/95dDKkKUSi9o
         r/gf8YBKr8vxBjS+Zl/ZQ5fviu/6Vcu8n/4gNsBrdQb3/tTOuRRzlY7e+4wtN9dkDm29
         ED+avPFa/fZJ2+Lv/ONFr8lrkhnpc5n8pyRS7C+vHbHSRgBeWUcHev2hua4pdnuTkGwB
         G5seEWJ3dpzWd7R3CPudMolYpOb689IoLDbBwMFVsNuyKyohLAiYgrHjMQ44z5R+JGU8
         DE9n+epJezgVXNUa8eEU9lnxUjTUugA9a5zzIPw7vDOX7hO8HuYT5RbZTh0sbIdH91Wh
         B8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797982323; x=1798587123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
        b=Flo+NB4PpBvT6wkdti0B7VTjWomYOMEZLcudkENs60g2SAX7xHKQD3kGBO27YwjYn4
         KGOwkE31JeAHRVmWBH94RZ/NEFaqPsmNU20gjFqgg8TV1x2Ah16l66QDXT51jvW+8OpH
         uTRKPgHDDjCHgsqbP5QQ/g1WrbJYFBsYAxestPLc4MhRUGhf4y4dPDluH4vNlwa7GV64
         lfxGmzNoJ1+d7yGfCe5My0bIAjA8O+1YZMrh3qOrgqzSr3yiKxBz6pabJdvXYBvs2ugK
         Hlix7ZidRV5t4f6U4ty9FnbFRCkoJ+EML6hfA8/oJOJpK3PwHigUHXpKWwPtELbnfgaV
         vy/Q==
X-Forwarded-Encrypted: i=1; AL+hErFG5yTFhcJPv4bcVgjxe59F2fCvdWb6nPxGuYDXFHNFiGBpjOzuY+LEIb8wVsvwx1Wj6/QrHQPMN1IVKa7I@vger.kernel.org
X-Gm-Message-State: AB4q+uGUfxOyUQiBiSY8Ac3CrJNwwK4A3KWLLbkDeGrP+7u3NNb7Ys7N
	pB1O+9oYdf6qIA/3gBPiZIx9QzMg0QH9fdBRD27edYBSy/W+nYHvj3vD
X-Gm-Gg: AZFdTZfkY+feMkxJc1n4YwQdFylw3uJhFn91kI1OMneTPlcIURvL96sU7arzJ+d23ez
	5CPM1RK0mNLEbfbdIeRtZNRnt3Ydvgx1j8CLyi9ut9aUZRCslAad/kEYePsp4EaNnjCEF3b45Ca
	qbCwvaEzyCb81+kvb/gUZabAby6tlm7yNbgE1ZB0xkZV8u92GGjbDri9EAqun2/sulMJt08F2N8
	m6B+nlsaA7xdilkdwuyIsClxhvjdThiY0ZRsIzIV6UkJ/XzqDXdNL7PxhIU+2XzNMBiwdV1HbXV
	pBwEGjGj2QLHTuI79oStEiQWHdcymk6KznnewAbCGgDs+Uc4vPnNrmkAWY4Uba9E3G18h2a9Yjb
	1D9zTlQh+Wp3GwS+u+UBShPhdwkFPM4DXdbDKbIvqNXiOEXOKnF+1iGiJo7PNBwMnffEPqer3D4
	laWpdYHWVdYG9a/sNOI0Y2Ma9l/dbNJviz/6hFSxryNikWYC7n66mxx6Py4QoYWhIoXQCcYo6Cr
	+aeuB+f9lcZ2jjd2iT6QA0GhmpddiJkwGxccsH96ZH1DVegVbhNgVy4ad5TZ1XjLgjZJzfLDRTu
	zOVOe0s2itDCsPu+dj5wwk72spJ0hcT3os9ItOHBWFjGy6ScVzrJ97YCpRWQaY9oILBf6FcT3aB
	nrUR6+03uNA5e9dyqJzR4MT8+s2u20lkYNWQR7aYV35cX6f71yBOq
X-Received: by 2002:ad4:5e88:0:b0:924:9a05:9ae with SMTP id 6a1803df08f44-9249fb7c446mr70826526d6.3.1797982322369;
        Tue, 22 Dec 2026 15:32:02 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4057fsm91055446d6.35.2026.12.22.15.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:32:02 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: zakinko@snowrabbit.org
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Date: Tue, 22 Dec 2026 18:31:59 -0500
Message-ID: <20261222233159.761986-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-ntfs3-03-v1@snowrabbit.org>
References: <20261125-ntfs3-03-v1@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 25 Nov 2026 23:18:20 +0900, Showta Ishizaki wrote:
> When a non-resident attribute is truncated to nothing,
> attr_set_size_ex() sets evcn to -1 and leaves the old mapping pairs in
> the record.  chkdsk on Windows reports such a record as corrupt:

Thanks for this fix. I hit the same bug, and it does more than upset
chkdsk: on Windows 11 (26300.10251) a program that opens such a file hangs
in the open.

I tested your patch on mainline 204d9a62039b with 24 files and named
streams, in one piece, in eight pieces and spread over several MFT records,
cut with truncate() and with O_TRUNC, on 4 and 64 KiB clusters:

- Without the patch, the open hangs on Windows for all 24, and chkdsk
  exits 3.
- With it, all 24 open and read as empty, and chkdsk exits 0.
- In QEMU with KASAN and lockdep, writing the files again, growing them and
  truncating them a second time works, and ntfsck finds nothing.

To repeat this with named streams, touch the file itself after changing
the stream. Otherwise ntfs3 does not write the change to disk, which is a
separate bug. I did not test compressed or sparse files.

Because of the hang, I think this should have a Cc: stable.

An AI assistant (Claude) wrote and ran these tests and drafted this mail.

Tested-by: Richard Varone <rich.varone271@gmail.com>
