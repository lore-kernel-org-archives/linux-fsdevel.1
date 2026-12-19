Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671860;
	b=CXAgNklG+clmImvIk3QsPxGf2EdRrmBhYOZpUhwP5HP+q5/iXQItWUpjuiWypFQdYe0E
	 lL/qd0DA7TD58S/t+RDsrQvquUOQg0f93PJAEb9aC2+2FuIS8IyzUEGIN/JV9Z6BiVE0C
	 Naf7mhp567OEklWKeRa30IKhD4DlEYqK51N5L/iuf4PWpqUXeq660Y1pBM5wHa9K4+uII
	 zwrRl0RuwQNiNLtmQBVBiDpBO6zIfCmZ8vOOnDw9hHef/Ee/W3BZRm9NLj6aO08DoRWl9
	 QJVsSQvwKEZzZd0EmTMqkZyr19+f4kZkBBRAWDG305gODCBIYAWCgg/CHAX2nuKzsFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t4mETpsrWCjyM5uriBPVz7LPvvtC/z3jdzCzQ/Ln5w0=;
	b=dNvvzaY4s5OedykGuZZwSN5XQGbxIEKjXACGgrmyxMkdJzF9kz7O9U0YVL3pDZRzAFt7
	 Aw4Ct0UKr6azMWVfyoAWO123Nszshv4OMlqKjDDhiDlU9fyRQxgZfpNGjaLibX58DT/RY
	 WJU3EtTCPY2iMtU61d+/Ebfa+Y3rKtdTyl8usRdeYPukxGNuAF+UqTdNO+AL7P+cnn39T
	 WKGz18ui0CUHqvhLOSrp/HKoBciLpZhaOvBQ4kj18eBH+8nR4uiMINsVVY5qPgdcOjtFy
	 T52TWBWPB7V2ppw2+VyQOuYGKqNKiOFud5UTl/CBU870SsqrqGLc9I9OOBUA3DbRwBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qh6V1fwh;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A768606A331
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 09:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A768606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qh6V1fwh
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so794567a91.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 01:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671859; x=1798276659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4mETpsrWCjyM5uriBPVz7LPvvtC/z3jdzCzQ/Ln5w0=;
        b=qh6V1fwhYE6fQ/PS2qFVRf78hN22Dtfl6UZKUuPxqAmm8sNdawp7Rizm3pBHhLUbBf
         MlgMh9Kpl+VA2HyFJU/yJYXen7r9Rt2S9m+jX+0gKi4RG2idVhBfxci494tSFuFZOc8V
         Jb+//sZtKkF39idrHvLZ6sKL8PyOwF3E+9Yo8IHIWGorE5TZ93oVkiqwafFChXRwsdMH
         9rm3r0bFgD+SDM7KOCqhbMNRCZ3lpabhL+2fS7Zk6YNUagQnuoBIGRq9smw3x47rIuR9
         piLyGWOMh9SqURXXjCtJl8WZohqAMdpghTiZw2ywEFKBOoWoOhFJ4OpTczEHne6eKQT1
         JXOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671859; x=1798276659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4mETpsrWCjyM5uriBPVz7LPvvtC/z3jdzCzQ/Ln5w0=;
        b=pEaOXuj1PJLqB/vNc0JPKbqdbPGu3Ff8Yvphc9g/WSETUC/Dzbim8gePnMJTZ83BXL
         YyGkiOf+1JJ9OJTWGoB35T1Nrm9CInOYucb8UGoU9OfQBbdk3pWVUv70Zz+ZPogcbdix
         PP121wLMsjLOjppXyJkaP+aYub3oE7Cng4T9anelqLwLH5c/ZF2Dp7bsnVd7MjRrUKPb
         wcRc8W8l/aw7+bDuxlp7eVgAW2JA3w3WHrcIUpuuIxeLkCjkPwk2B04ePo/+MItq4wSN
         ugDPaiHOR5ebsqbDGIey7zm5A4gVQ2fIgy0l0cGZQCLfNH8Z80o//QmX6VipPj6tQT4s
         6Cyw==
X-Forwarded-Encrypted: i=1; AL+hErHns9sgwtnbyDmH+TMqF7fZKsS/sWTANI8fX6/CBGTHZ6D7b9UW0F/eTFLlctY1qzDODGA2rnZJOlVd7pcn@vger.kernel.org
X-Gm-Message-State: AB4q+uGXi4lHPn+6+mHJGP2HeUE8twLevW+yK8Md750VcWiJQt00YVrp
	9EIKX9q42qPuiKwy0gvReYNSBb08j9UswuySQABMQX9rtmzJ8q2e3zeb2wFA6OT6
X-Gm-Gg: AZFdTZe3F8GRYDQsqPbqT4MT6ApLrWgtP2yMZ6mo5WFFF/u6k0kWrYYtPuIkA6AhiFb
	b3XS1nOMS0HePs2WumQMbTaYNkt2xH7KrXp7pbW+XJX1QTDBDQk6mHmQvDD31HcadvSIZ2QLGJW
	3bEEL5CJkONv1ee88ndUwc1Cr8LlIbA3Jm+3FTaGE6hiEdCuGOOEVIcdMPbRuwisSjUKCGUElPL
	juf9AbOhZM+1ceLN62rdmcu2kPcxt1kTiU6qqciS+WosuZsXihY68ckvQqHUB+RTu0ooF5yFsDG
	uMySV82VRTc/DCtagAowwdChiB3jYxU5WVVLzvnKLGm1w/l091y404qMOPaPSDiJugZexcuej1w
	mfKvAuIv0S05iMZynriVvcT3GhKh6ZZJranoHpdgAurRlUvLCEY8CHzFlS+EIhow+HcmtzGoffh
	WMnQEOhirBljEPWzguYcpX/ao3DREbL2mvlq1mnFl+TveJxS2QHrNfvSDiKFklpXhgUk+iqDKsn
	arb+T26xXrI+KQl/smimN4SGIRCF3vCNC2+EcZHui97o5Ef2k65g4YQeTviGwzxnYNVQZHlZx3p
	kmZvh+IDKTq2NYyRi3eU7wWX8oIATpukaY10OSpYVyvrqrV1n91qGz1dM2o3kw==
X-Received: by 2002:a17:90a:d884:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b9b3d49dc8mr884455a91.50.1797671859373;
        Sat, 19 Dec 2026 01:17:39 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08dd528sm2279503a91.14.2026.12.19.01.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:17:38 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] writeback: limit dirtytime_expire_seconds to INT_MAX / HZ
Date: Sat, 19 Dec 2026 17:17:21 +0800
Message-ID: <20261219091721.1075000-1-flashhhhha@gmail.com>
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

vm.dirtytime_expire_seconds accepts 0 to INT_MAX, but its users convert
it to jiffies as dirtytime_expire_interval * HZ in unsigned int. Above
UINT_MAX / HZ seconds the product wraps, and inodes with dirty
timestamps are written back more often than the setting asks for.

Reject values above INT_MAX / HZ seconds (2147483 with HZ=1000, about
24.9 days), so that the conversion fits in an int. Writing a larger
value now fails with -EINVAL.

Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
v2: limit the sysctl instead of changing the conversion, as Jan
suggested. Dropped the Fixes and stable tags.
v1: https://lore.kernel.org/all/20261218151451.838531-1-flashhhhha@gmail.com/

Tested on x86-64 (HZ=1000) in QEMU: 2147483 is accepted, larger values
fail with -EINVAL and keep the old value, and 0, 1 and 30 behave as
before. Also built fs/fs-writeback.o for i386 with W=1.

 fs/fs-writeback.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 122a02cc446d..f05ea4e025c5 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2670,6 +2670,9 @@ static int dirtytime_interval_handler(const struct ctl_table *table, int write,
 	return ret;
 }
 
+/* dirtytime_expire_interval * HZ must fit in an int */
+static const int dirtytime_expire_max = INT_MAX / HZ;
+
 static const struct ctl_table vm_fs_writeback_table[] = {
 	{
 		.procname	= "dirtytime_expire_seconds",
@@ -2678,6 +2681,7 @@ static const struct ctl_table vm_fs_writeback_table[] = {
 		.mode		= 0644,
 		.proc_handler	= dirtytime_interval_handler,
 		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&dirtytime_expire_max,
 	},
 };
 

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

