Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462619;
	b=X5QQFZSrDrzSJeKEI3wLBKDwrjewDiRnaGT2ZAfaRTxttN1OR6S4KT2mNl9f4zbD41kI
	 ATqWjI5I46KJKxUZfcDV8Qc5306G/b6gPmJMDKcNIWMOIV2bPIUAxuAonUgtZQT6LkMFY
	 sZNm04XyLcs6jolF/DqmmGKaaHi6Gmbwi50mSG991qFXP6OvH/MScwXEeWOBLMDosWsfe
	 NiD1xvrdSV9SRPdsb+BoZaepsj1XlomfQacvwo0+KFKuLY11GqedrWh4kElMGQG3DpAAB
	 EdqcH0Eg6HEwEzNikj15uUlXvkA5CwqQE4i76d52wjZ82AVonDPtQzjv8Nyl0RcqykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gVYliRiI9I4lJfHYJnmi7aPkP6YAKoKpOXfkU0y9Gxs=;
	b=r700pKq4FKyFgAk4SiH9ybxP54jQhiKCLyXqhcb74IRxBywx8C2KHa6t6KQgQm/Gqc0a
	 9E09YxmQ+2WuoyOtWPqopuzbMVqxXI3uIvxAGzAvw6ufDEEHAG8iUK0G4eRweIVZrRgOe
	 LggcHb3a+5maEO5BJQ4tBntjrDVkdZajt8d6d4hr/Q+WceBm2piradyoqq2sYW1IbQ0Z1
	 vPBCLX6KDQDHI5pIHFSkd8iTLXxEoshn6BHI1dKS6M9RILLDk3Dy7Wx/q5hpenGRpgHgy
	 93afgj0hhandI3KBU6xr4+8ExI4G9CpUnPRInT62qE53wPJx73UdWAM5fmT960Kntyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EovyjU9B;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C68606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EovyjU9B
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a1861ba29dso29159241.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462618; x=1798067418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVYliRiI9I4lJfHYJnmi7aPkP6YAKoKpOXfkU0y9Gxs=;
        b=EovyjU9B02PDZQSRi+a9Ldf1c9WS9xqdyO+5v4f5WQV7MNdE7pvwezySdc2I0sanIA
         EwCn2zpz89HK+FE5OukeXYT4/JekkRe+GcrA8NZDvw/FQ5eKnUdL8Cg0gr9JKkb/+aGh
         CeL38oCKZbQn3mg5MhEudG6o9fr/2t/iQ4x4pipjna/8bbegizIkMoJ4qj0ljFSV1tDT
         piwfcCTrwFnqB9DsZJak/5lOjdjN2P9d4Y+/tIKVMnPLPL1+NZ8ccEGxQWmqYkvxwixp
         U01XPu4CyeQrk3b/MZUgKKQlUkjumEwh6iI2YoqqT4xOqW2Gv7F761dc23PeFwjlYHaW
         qPwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462618; x=1798067418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVYliRiI9I4lJfHYJnmi7aPkP6YAKoKpOXfkU0y9Gxs=;
        b=HW6PI4HeXFY5ICYnqkfratx/ikLP/kcGyOFQvLRObC7lIBcG6qf1VzbjMrTtMQh2bC
         QgPGht3s7blLUHq5yepjXT9wJJP0AmMoSTrZNqtddVWVFRkAzu66EC66bhTiIJM5RJiE
         KQnzp/hG6dJBZ5HOrjaW/7cifiTJr3XjC0YsWBeiPq6YMsLsgr/yajeffhVYuXd7tPzB
         mliEH+8I6mS6/P4mQytly8rswV2BfSYZ94/lr1bABWGLRHq/i3Ms5rEoUmnwdkEHFABS
         2fjkUpdftgd6DJeVbWgOz0AQGSRuuMIxT8b37tmaBsJgeQUTqq1doKSYHtB/lfAaUocL
         phWg==
X-Gm-Message-State: AB4q+uEHVNgeNTFpXNwEVRTPauM8busSvA+B6diyZC9GqneUO0OqG+CU
	Fuz4W2rmOka6qhGUUrEPeSrxJ5hUfke0fnI2xwwuUFl9ce7K5bdcaljM
X-Gm-Gg: AZFdTZdaH79zmS89zAvcJrb8h3NeZi6xBg0YWW1rMGMZfvCbH8xpBHWjV2Z4t+pH95a
	yAOFX8phaDeThKeSZcv1Xy0xzT6jhlkS3zT1PsuGc2uhs9Zx2kePS7iJ3b0g3+t0Hvv6nQXxwOF
	PuPQUQYtimfSkGH2i5t81OmmYdn2GW/nRkUWWQvl0gA/wr0h76Kl+/pOQMMWbS8MRCJlI83FsRB
	5pwmH614sD33UokMagDj4zaP+A0QZy3Xg0FSvx63XaXjtRjJ6iop5khlYOjFBCvQXFNFnVS/3RY
	l1LzfpKfgCvub/u9lERDJt57ScMu3ExeW7g+tWSI0r5ENKAMIpeQBXBs+Npsk1NwibZ7tK0PjHS
	UuqvDRUUL6MjfRVezrnzHL6whvAirrwOidE3s5UW6NZdBBi/RNEpBMJcHEW+PEokJ2YlHJCLJa1
	Ez4JjJA8s9h2MDt7Tj3putY0jL/p5M1jRzPnDimlTZFk5Fa5zyUE/nv4/FUGBSu1MExzzgKb2P+
	mA37J2YMMp2jUHSlOYBFisId0np8q5bTLKkkaL6eqB+OxksBr+jqSEagWs3Gg8OhHRYBcuxdhes
	wajrOXhMAqjAYqI74EzcoaUgZ4huh44pnms/9gOC6hy0AudPWokRVItKiiIc0HwyteRwsg8FqVf
	03ynT2UUPCeK9eWyQUPJWCDT2rFsfrqZ5ZdwFn6qvHXzbZqsdGBwxRBfBMUu8xD5irA1ZdUEef5
	d8/j1BWw2a4KGOKwc=
X-Received: by 2002:a05:6102:41a9:b0:7db:1b97:9798 with SMTP id ada2fe7eead31-7dd5fb38090mr569071137.16.1797462618319;
        Wed, 16 Dec 2026 15:10:18 -0800 (PST)
Received: from instance-20261216-142028.us-east1-c.c.amd-fftz-genesis.internal (101.203.231.35.bc.googleusercontent.com. [35.231.203.101])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1701e6f91sm2229317241.10.2026.12.16.15.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:10:18 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 0/2] hfs/hfsplus: check hfs_bnode_find() return value in brec.c
Date: Wed, 16 Dec 2026 23:09:14 +0000
Message-ID: <20261216230916.100451-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Viacheslav, John Paul, and Yangtao,

During static code review of fs/hfs and fs/hfsplus, I found four places
where hfs_bnode_find() is assigned directly to fd->bnode after a B-tree
node split without checking IS_ERR():

- fs/hfsplus/brec.c: hfs_brec_insert() and hfs_brec_update_parent()
- fs/hfs/brec.c: hfs_brec_insert() and hfs_brec_update_parent()

Since hfs_bnode_find() returns ERR_PTR(-ENOMEM) or ERR_PTR(-EIO) on
failure, passing fd->bnode directly to __hfs_brec_find() and
hfs_bnode_put() leads to an ERR_PTR dereference.

Both patches check IS_ERR(fd->bnode), release new_node, avoid leaving
an ERR_PTR in fd->bnode (which callers pass to hfs_find_exit()), and
propagate the error code.

Validation:
- Compile-tested fs/hfs/brec.o and fs/hfsplus/brec.o with W=1 (0 warnings).
- Checked with scripts/checkpatch.pl --strict (0 errors, 0 warnings).
- Not runtime-tested (found via static inspection).

Thanks,
David

David Maximiliano Hermitte (2):
  hfsplus: check hfs_bnode_find() return value in brec.c
  hfs: check hfs_bnode_find() return value in brec.c

 fs/hfs/brec.c     | 14 ++++++++++++++
 fs/hfsplus/brec.c | 14 ++++++++++++++
 2 files changed, 28 insertions(+)

-- 
2.43.0

