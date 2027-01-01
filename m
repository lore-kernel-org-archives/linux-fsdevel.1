Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795787;
	b=OpKCBnFvol4Wy0+1/gKEgA0SeUX1wjFHJGoS3dIRMkscmGN1CiXN+y6HNU+7yVNPLfM3
	 dWIKo3+kmMCAG/Tojcmt00tpjqb29cmQd3hV8wIzNcbmsuXzIXoYrbyFvz05RW1Vq+Jje
	 lhqx0MRc0EFVWe0b8D94lmNBGqv+BB8rcQXejSENq98Lhm01OVt24Qd8GY6StvE9shCR/
	 L5RMiRIfcXxVYCHN73B2pFX4ziW+MlQie4Yg8wTC5fFguLgTpt6pipXyvoGryj7NHEBT1
	 4/ePIN7TFQEFYym83jnVwl7D+tfK1lLm3tae4xgOnhRJ4si8sgC1QUscYrTObTnvDEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MCaaHfyHx/MFeBMzp+O8ori/0SOXJRbEpuE/R9TISpE=;
	b=FrUhUnGRQiduRQ9Ja0mMBX5XteyMMjkf4TpSO46ulHV1s+K2sYOYLOa0uvZ0XRTJ5X61
	 FfHFPiRVYITp51N2VsytKdcTeaUOccLNZYjQfS0ebf2aJRNj+zhl+MrRvhuLlqR7GZSpW
	 nDilA8xpB5ssz1XxSI6OokRKHFBvu/Mu8qNTE0Lk5qCRTf6JrHX8BH8xW+7/3dO+8Xcbz
	 pidx4/SB4pNCudnGR7UslebPjdNJ8K23CneSa3TekuY9rozBBP1JMVgojNmyMKWEeXYkK
	 s3Bvn/YLJXTWl5bivf4FQ+3/VkbnnyVVfrgwlnJvXdZgOXrItRF59hEFrSby9wFMz7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sq3IyS0j;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AAB606A683
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 09:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AAB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sq3IyS0j
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7726a6457so39809615ad.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 01:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798795786; x=1799400586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCaaHfyHx/MFeBMzp+O8ori/0SOXJRbEpuE/R9TISpE=;
        b=Sq3IyS0jDRpluk2VSsMklpxJXzl+Q0VFyl6f7fv9kq03YQdCQL0aadBvorEg2tC7xO
         NExbCQXXsYvLAVCT9R8WLsBY/KGCBwyr2zn+W+EEKtn9rLpxlQf6vUgVgIUFf55NupL3
         g3I3B2447LncazjocYkgeITkRW+9Wa9IN4NDHt4W8he9xXo5Ndo8tqZI1bHfNOYKiSjA
         nDOAmcYQ3oP6ZSAsuId+ROivqzIp6QBQK/tQZshaRB7FY05Iz4S20M57vnwKk/jSMN3E
         Nd6NEsndA65N/3YUQbsua/dvqcrM+XNl0ta82ebstjar8HVv4QpZCSFPkLeNpPdzuJAW
         ClCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795786; x=1799400586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCaaHfyHx/MFeBMzp+O8ori/0SOXJRbEpuE/R9TISpE=;
        b=1cKmFCc/uWkje1M+kHZP9Pb5mfj3zg3eb2Bkray8mXMlJAkD9atQ37D7ufO0jMQKWe
         j9pQrPORJfB51ieBdV73+Rz6y7Zjos4/kRyFyB/68JCbvYdU+zbDYFoKe9QB3fUpJVph
         FV7zNDMs5LtabRIJASQ9AnJcP295OUI5+LPz0cDdW4ifQHTug+Eq9c0qS7f6HDxfhMsC
         jEAhoY2EkQTgMt5ul1yaAiZpyGVKYxsIfS4CZoYCY6iApj4Q7L/UKggZ8Qx87n6DOwt8
         ZQ7tZX6/xt4j64E4Me7UjJyTx62jqXOu0keD5RfVRFCKVpsnFSMImveFtuZbFnGsNtXh
         P0XQ==
X-Gm-Message-State: AB4q+uHnK4cmNqHo+qz7n1k7dcWUymwszDNscNssSgaCLBTKig5Bf2hX
	utRk/9zdWsOCX2FhaD7e0KNmxGGnb5bTagszLSTsKyQnaKnu/3ILPk2uxxYLc3+H
X-Gm-Gg: AZFdTZcL+swj32Y8jP1MHEkm6MPfDN+PbCxOu1GTCkmFUQsOeH2P7i1jUAWfChtwVCn
	z16h6+rLIVODrOyepvDSHHAxHLTMYQ8xxzJBqaBAle/GjSRmvepjUm+b3h9V3h8CJihfnjmvcPK
	ZO+xbPiOVO6OY0pE3or/OYsH6Vk1y3CnWgw9TXNSiTu4XOtb86O3S0aQvmADOs0SzmCjVCD9ixL
	nRfx4gJchqNJOwTeFZTwtv4iTcYAiuhVl+0LcbqZLDFb1Cge5tug/556p1BEdEhm2EtMuw8MRS2
	B3CbpY19MqACRJqsm0igQM7C2gLUBCkae1T2J8Ccu7E02CabEXL118+kM98FoU8Tfo/nv0ZcMU+
	NqDFytSLkU1m/c44nRGL4F1IuoG/UzA7+kCZCSDqax8yytiTa/onrhkDK//JdX7qc/2BFZnriGG
	4xt71B8D7n03iPqSvfZU0UTNZrPPNztrX38JekjuaNMTw2YtcC/C20+qUxWu6zYWINypp5VNaiR
	ni6VTDLcCbJkxs6BaJmqkEYL0wuy00bXYiP/gjG8lWX1M1tEDBXd9CG88nZvYWg3/2XIdTATL+0
	b60Ro8XhoiL5/8gDE1+Y/+LxfdkckSCTqoD6+crGGNdtSQb6bsuQkNWnjhabR+jgxX2fxBE3R9C
	5N7Kqpw0KU7tYEI5UL2ih8o+dNMRAPj+XS8hU8tPt+w==
X-Received: by 2002:a17:902:f790:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f771d46ab9mr233375085ad.5.1798795786395;
        Fri, 01 Jan 2027 01:29:46 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm232793025ad.34.2027.01.01.01.29.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 01:29:44 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] hfsplus: fix data loss when rename fails on a full volume
Date: Fri,  1 Jan 2027 17:29:38 +0800
Message-Id: <20270101092940.89283-1-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

If rename() replaces an existing file on a full HFS+ volume, it can return
-ENOSPC with the target already deleted. This does not need a corrupted
volume. The deleted target can still be reached by its name, and its page
cache still points to the freed blocks.

Patch 1 drops the page cache when the inode is deleted. It is small and
fixes the worst effects on its own.
Patch 2 makes rename() fail before the target is touched. The cost is a
larger reservation in the catalog tree, see the changelog.

A patch from November 2024, "hfsplus: restore i_nlink and flags when
rename_cat fails", dealt with a warning in the same situation. It restored
the link count, but the catalog record and the data were still gone.

Tested on top of 2c73838e66db (hfs.git for-next), without and with the
series:
- rename over a file, an open file, a directory and a file with a second
  link on a full volume, followed by fsck.hfsplus (UML with KASAN and
  lockdep; x86_64 in QEMU with 2 CPUs, KASAN and lockdep for a part of
  them)
- 4 processes which replace files by rename, on a normal and on a nearly
  full volume
- xfstests, 298 generic tests (mostly the quick group) on UML: 133 pass,
  158 do not apply to hfsplus or this setup, 6 fail, and generic/615 did
  not finish. The results are the same without and with the series. The
  failures are generic/091, 128, 131, 263, 740 and 815.
Not tested on real hardware.

A reproducer is available for the maintainers on request.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI assistant,
was used for the analysis, the patches, the tests and this text.

 fs/hfsplus/dir.c   | 72 +++++++++++++++++++++++++++++++++++++---------
 fs/hfsplus/inode.c |  4 +--
 2 files changed, 61 insertions(+), 15 deletions(-)

base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83
