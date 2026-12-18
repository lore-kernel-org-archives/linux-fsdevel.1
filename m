Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561500;
	b=VBUNui/sl7PiktejQs4kMbmam5ZQszmYTVL3jfRFlVlBopYzTMxZRr83cSpiVe+4mg9N
	 OOvb9gokknkcxOnk/afwVRQXDPnjUXB0X4UICkT17+sdkKsY6i3LfgRPSXdZJVMCUYja4
	 NDcQP4pqZ3yBbeWabc1LHwEYin7wQUlZNq4q+Qb68Eg2S8ilzxhvacuuZaIQkbN78Pn6Q
	 pYt+CHzso5qDEZ3rAmEn3bW20Jx93lP3As57054mumUx+eliOT2uSS+rxmaZuVqZkzL/f
	 eLOV6hb4MOldFMbtmyvaRbwkdZb2irzj/n7PTso0i8kTTHmv2a+2IdKgteP+SG6wlLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
	b=Jv4fnCStk7kS1PgOYGGTyKa358UVZrNYwzaJ/cg2Sp8IO2QtDh7So5RvQc3N2awMZV0H
	 k4cz2wuHQ4pa+MRPtfb22H93Pm1dvcx8Czx+HdlleB57vQXnnO8wRBptyx29vjaekiZhI
	 I01d9xODyLWv9oQXddYe4c4uyMO/xoVJzP0BFyPrh1EqasgoCer4KAgrjwRkopfLCEFXd
	 8QEBRj/E3T+fWx1er/htd9UFD6cENJklo1p2BhLoI4GZrUkY1c7nEm3LjTcbRXIKzg8wC
	 0uvPWZAu0gbDAPYo8grOXKd3l740Mo4bGl+OocWUMbpy3GZLgNtR7zZDVrGNylxtCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPR+1JEV;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73818606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73818606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPR+1JEV
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386d1859e1cso181884eec.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561498; x=1798166298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
        b=vPR+1JEVGO3FQhDWVRpgfC79ZsgdXhF8vxixPOYr0ceBv07RywUjDnOyPM2BfBlmPQ
         iBpxF2fpnk+w48a7u+Cs1AdXvo+jUxGtwvAvM/4kcgv+8dohoWoRevcBRvJxMepLBTd4
         vP7bJGeSznv5rnG7UcjUPtxD4leZSiBDTtLlQcBy2INVyrYzMl8AjxzVtZyQnT8PPyYW
         cWzElMzxl27ybnS02PWmyLsXahnlZM+CbR6cyT2GrWB6SXFO4ooAcGvyabaNLF0nNZhF
         mmImgL743CsD7Hvinlero97I+NDkJJtaljcwFuhI7dhm20rbxAk14zHrAGA/s+c+HBBM
         o/VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561498; x=1798166298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
        b=neLqHbVV6SLQrbYszrsUak7PEcKvKMndYuqdVVpQ2ub/6eYekmTVO4QboLzW7jqMcv
         VC+4tS6jq5uQ98C95y20ash4DH1C/hGQs4y3JANZmYWx8/L0GfAI85UWqBTAYXUJqD4i
         QAj+r38RjnB8WzggtjUGWMlHkbe2Jj7mKyqxILth8guWyuO0dgzOU2F0WlHaSE05r7ok
         FET2wBb/XCPoFaZiQ26LGmJ8A01WCIcaO4tngkCuxrSb8jp6oZ568Pi4MkjK6kxM/dUv
         qsqqtItaNvqFzn/f9YNOI5u1Yz6iBUIJX4Q0X5fQ7aZQWxHLyhOsoapqydZPumC4Q5V8
         6ufw==
X-Forwarded-Encrypted: i=1; AL+hErHhtqbDrhL3S2ExGvGA7APfTZnHXsAWF/sMXw6+r3yMrbK5lARA1uG8+/tHZZLXN98LwZCuZLg7PEuZnvQH@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ5b5J7qC41CrF2TAKEWRaor8xgttvxXnqz9sy9LEnLk08Id30
	DCd94MXERMsnDhpYglrqnAqsbf4qhi6NFwG4EX6pczqpIznQGh0f6z4Y
X-Gm-Gg: AZFdTZe+OSvGiF4pVcoOX5fK/OBWwTBSLR41VsUvRnXRk4nl3ParBQi/AmdlkaYpsyp
	ZCEvXpeTzKtunYOZuox57KN1vLpTro3V7/uw0/drRwdURnO3MiRp71sbfyp85kyWmEzj3IyYQo9
	/0wUx1VNO+n3wdoHRgCSsUqmqcgYy+yD7dODfJz8yELUnWo0pY78s363J67iH2GED28EFgfHUDC
	UAM2XRgT/L/Veg+yUpklaiCmg6wMyg6e25hAK3eQyOb/W621DUiGbKYygKQRwyESHq1JUrL4hmx
	ajnt4qlnlO+J/TDylh6Me4IuFGToSSPS6jUFM+OCYv4YHjZxHXl0AfU1tVJ6Rz3XqpYwfxEN8pO
	blG0W9tS2SioLRy759UTztAMH2p0Xad90fYKVLFBQ9Z7m6ggSvnzOE/szFoO1283G5ZT86j0eAi
	j9CqTFwPVYFADvBI5LMNZMJzRAe1KwnCLftLZLIzuupSgMV7EUmnI24qA18Vtym5ifYxp3N2F0t
	zzEwh5cpwnARXtnk3H9Lw26dR6UlpEL+wg9e9ZH9R/GVSCF46QtH5NFvr5Dn1W2C3mJWmKimBed
	FsE5PYtLAtLJoQOdPHnzsWHknUZN5EEsIDxZ7qKMFSaGq2Jn5AUaEFYn4LlvvCKNm2PXdhzrLgO
	c6PYyI6OZvKc5WHSrVviBtBpBS7aFp4nGcCRkIeaJ+ygoY9Yp
X-Received: by 2002:a05:7300:430c:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38a72629b99mr5647052eec.11.1797561498448;
        Thu, 17 Dec 2026 18:38:18 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26085568eec.1.2026.12.17.18.38.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:17 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Shuah Khan <shuah@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Ian Kent <raven@themaw.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] fs/namespace: fix statmount() STATMOUNT_PROPAGATE_FROM root handling
Date: Fri, 18 Dec 2026 10:38:05 +0800
Message-Id: <20261218023807.81673-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

statmount_propagate_from() currently passes &current->fs->root directly
to get_dominating_id() instead of &s->root. This causes two problems:

1. Querying a slave mount in a foreign mount namespace via mnt_ns_id,
   mnt_ns_fd, or STATMOUNT_BY_FD checks peer reachability against the
   caller's own root rather than the target namespace root, so
   propagate_from can incorrectly return 0 even when a dominating peer
   is reachable in the target namespace.
2. Accessing current->fs->root directly without current->fs->seq
   synchronization was reported by KCSAN as a data race against
   concurrent set_fs_root() (e.g. chroot() in a thread sharing
   fs_struct).

Patch 1 switches statmount_propagate_from() to pass &s->root, matching
statmount_mnt_point(). Patch 2 adds a regression test in
statmount_test_ns.c covering all three foreign-namespace selectors as
well as own-namespace and chrooted own-namespace controls.

Tested on db76e4b3b62c in QEMU: before patch 1, all three foreign
selectors returned propagate_from == 0 and KCSAN reported the
is_path_reachable / set_fs_root race; with patch 1, the full statmount
and listmount selftests pass as root (and the new test passes alone as
uid 65534 with both TMPDIR=/tmp and relative TMPDIR=.), and 3/3 KCSAN
stress runs reported 0 races.

Jingbo Fan (2):
  fs/namespace: use the requested root for statmount() propagation
  selftests/filesystems/statmount: test propagation in a foreign mount
    namespace

 fs/namespace.c                                |   2 +-
 .../filesystems/statmount/statmount_test_ns.c | 331 +++++++++++++++++-
 2 files changed, 331 insertions(+), 2 deletions(-)

-- 
2.53.0
