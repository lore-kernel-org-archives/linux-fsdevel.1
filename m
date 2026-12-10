Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946088;
	b=wyY09M4FiJWKbjcSedBZyFhJFM0pfDfXk1CLsnvthu3+SO8J3yDZJ5hEUt1B6BnxtCYZ
	 ZAWmClgXq7vO3P2zWkGE/FYHvtt0hrSLHWrN7RbQyU3P18mm5U3mQIEltQ5C+wTCDGbm9
	 8u8aZ86qhnJvVxBj+T1D6xXZ9lLrgvPXb76AqdFxpAUh/GO9KxyMqGzaWdouiXumH8rn3
	 0j9Pi0E29Cz60y/wv2EkMGO2izjG/jq2h8vrQEcQMrV0LnKCrTwqQw8EUoN3x9i9z5nhN
	 aWchbXb3HWoJ5Yoc/1bF+jXg/1QuRFyOal3CuOkApGObl5cLApRkvVBT7GoFSWuTbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p8nqMMmF3h8V+9lblPJbOY22gu6EUyQNUN/fbG5RMPs=;
	b=VbbnkryecSsEHS43tP09wEbDPdg8daBRuKa386owLvEavRRv+Qt90H72oQyVM+7idwV5
	 y6/9T/V2VupfB2w9haQGvgJVy9QwHH2I+lCPMq4m3QCDK9zjn+8hP5hBs+fUWPTv3CUYv
	 QpnHnbKIymnJmpWmH5celqNrChVu+mVTa3KrUuSdwVOLpnh+YNuepkhpSDiJhzGI6SC2N
	 opzrDmm6DYDNCDWf63H3NI2xmBhMq8FNM6IgpB0WCpB4ApGqcWZUrkA8GmaHzAeNkejJ2
	 WPocpKhWRO8EEuBBC4llg+KOY59IVFgrlvKHMu5KVWQWR6skxn2XMfh7yZ3vP0YD3Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIt4tk83;
	arc=none smtp.remote-ip=74.125.82.193
Received: from mail-dy1-f193.google.com (mail-dy1-f193.google.com [74.125.82.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166E5606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 23:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166E5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIt4tk83
Received: by mail-dy1-f193.google.com with SMTP id 5a478bee46e88-387609bc451so92730eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946087; x=1797550887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8nqMMmF3h8V+9lblPJbOY22gu6EUyQNUN/fbG5RMPs=;
        b=mIt4tk838z2pY+vQ7hd2eE8wcU3Ksk5z8eUb5C4ylsuFHXGjOU/goKn5o9KZdnC/4h
         PIVe4+MbHECYt2FbQlm9P80q2AIG+VBquPkFNZJTDvxh1x4g6/O6LIHpQ6pqdgtw4uMT
         4KyhP1xkBgOKP0DKU1PYcBY1q6VtQgwb1NA5t24TCWNz0XnLYpASRc1JpwPu9Sk7gZ2G
         QObVA/Y5gbQJ9tEtEOkykqqQSikxFCKp7LFKaJtWOQ8t70uUWQnfwU814AaygGWbLugm
         DgK2L011PSgtIcIT4y76VsY0N1PTze19H2ha4aFbkDm2EO9oOHjcmFYEniNU3uwG1+yE
         a6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946087; x=1797550887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p8nqMMmF3h8V+9lblPJbOY22gu6EUyQNUN/fbG5RMPs=;
        b=x75pfnkpSK7fgVpgU6sLh4t5Wn18viuIxuKPYnU1TDf7Mw+Y1n1wtpdCsoKGF0c5tJ
         lPb2CzzQ1ke+bBuauMGqi5nbmbPO+PTTiFswhQTAZVVT/yxporDKGS5W+NirpKr4wz2w
         PC62fhF7DhCAvGbQoc+rh3FX9FCAh3l4K9QgFimu6peeD6mg+Hc4e8wi252JdhyT7bHN
         vR/WxFWEBWHmbdOfmShu2kpDuzSVHx4gNg2TUT1bgafnA4JBNBbLyE73U/8EzkQNUn7B
         wHdiMQc8WyMeixH1jeV3xFwETe1Mi83K2xgQ8jdTqsIuEBY0wld3dvW3n0PkvJWzyZjG
         Kj1g==
X-Forwarded-Encrypted: i=1; AL+hErGOJN4V0ekHVmf5q2vCh/lIZx8zM5eAqpQCBTI7ZqpQ0SbLTHkghDDURNspA1b8MldzT2ZCg+DaUdWUJWxV@vger.kernel.org
X-Gm-Message-State: AB4q+uHGTB2/DUSloMbbSECy6jpGMqIeEdI2UXUnEEGXeTqoz4+9xlB0
	+l5hkOGqr/ZcSLXt93xTAB+WK1LQZz5l5hTI+bgCXs6WmTRHH5bN7z26tc3yUV8nwz5BSw==
X-Gm-Gg: AZFdTZdTDnFMWXurE+vMiU7JVtXfGk0fEs7VWkiTWOfNTjxYEdsERKdwZHt2mAAEJ0S
	2KgJO6qc2dL07e9yZRfW+Vv5bZ/UYhdYm8sQOuaNK0w3/TrjuuBMF7kA4Xyv4IjdyT6kPyVCODP
	Q1dhSxKdy8BWl5ftZ3H5S5Je5GiXdxARNPr3hx5q7KPCcHaGg51MgS8h76YXgyPUaoFtMffrmMm
	IxsfIMOx8YKCs8upjMyLD0PbVxK3lOHzN3//PvT2IIDp/TqrIM9/MitDsfxPkqEV97dMgIdzpzc
	wSGAX7QD1+7MlSZd4gZZTbn7eLHbEP5Z0Z/zVdbanaX5R+a/fJZPOhp20IFlaARV8lriRQF7oNG
	GgI8QbpNKbcXN/CM9HH0veLyYjgbX7t7ZU7Wf+gwVc23dZrFJNpAVo80gyddPF63GPNBFPo1aXM
	nNj/Enz2FGJlS5qUPAyCOLrT4P3k3Al+rr/13xGd3JKUZc5qgsZB+2NZwv2AMkt171Mcb/VxI9T
	EZ6LTMP5+puDmmFMputXxqAaOYvYXR1tyRYBmd60KCgqicKnPU7qiFdXUPsM2Tho8mLPl4JKuIy
	SjoEtU3ECIUnGJReyvj31Yks1FEOYkbIEPIuB1uFol0Ihv5TqHHoJ0Po11S1WwqsBCWQoox/0x4
	HzP9Tw9/u7tXUJz6VYmGRJwFGoUJL3seaq1nVPIAaUA==
X-Received: by 2002:a05:693c:2213:20b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-389e38d6794mr555838eec.1.1796946086944;
        Thu, 10 Dec 2026 15:41:26 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4dedsm1384339eec.24.2026.12.10.15.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:26 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mjguzik@gmail.com,
	dai.ngo@oracle.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 0/2] filelock: don't hand out a delegation that was just recalled
Date: Thu, 10 Dec 2026 23:41:06 +0000
Message-ID: <20261210234108.29596-1-dennylin0707@gmail.com>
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

With F_SETDELEG the owner of a file can make unlink(), rename(),
chmod() and chown() of it hang: remove the delegation when it is
recalled and set it again right away. The new delegation was never
broken, so __break_lease() keeps waiting for it.

Patch 1 gives F_SETDELEG a lease manager of its own that refuses a new
delegation on an inode for a while after a recall, the way nfsd does
for its own delegations. Patch 2 adds a tracepoint for the refusals.

Changes in v4:
- note the inode again when a recalled delegation is given up or times
  out, and block for two to four lease break times, as the breaker can
  still be waiting after one to two
- keep the time the filters were last swapped, like nfsd, instead of
  dividing the time by lease-break-time, so that a change of
  lease-break-time only changes how long they are kept
- don't take the lock when the filters are empty, like nfsd
- hash s_dev instead of the super_block pointer
- Link to v3: https://lore.kernel.org/r/20261209122806.87651-1-dennylin0707@gmail.com

Changes in v3:
- block new delegations after a recall in a lease manager of their own
  for F_SETDELEG, like nfsd, instead of in __break_lease() and
  generic_add_lease() (Jeff)
- block for one to two lease break times (Jeff)
- add a tracepoint for refused delegations (Jeff)
- __break_lease(), try_break_deleg(), struct delegated_inode,
  struct file_lock_context and the trace flags are not changed any more
- new subject, was "filelock: don't hand out a delegation that is being
  recalled"
- Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin0707@gmail.com

Changes in v2:
- don't lift the block early, set it only once a breaker waits again
- break the leases that are set while __break_lease() is waiting
- Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin0707@gmail.com

Jeff asked whether the inode hash is unique enough, for example with
btrfs subvolumes, and suggested lifting nfsd's bloom filters into common
code for both, keyed by file handle. Inodes that collide only get a
false positive, so I kept the inode hash for now. Sharing the filters
changes nfsd and how it hashes, so I would rather do that, with file
handles, as a follow-up on top of this fix, which is meant for stable as
well.

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file.

Hungyu Lin (2):
  filelock: don't hand out a delegation that was just recalled
  filelock: add a tracepoint for refused delegations

 fs/locks.c                      | 138 ++++++++++++++++++++++++++++++++
 include/trace/events/filelock.h |  22 +++++
 2 files changed, 160 insertions(+)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

