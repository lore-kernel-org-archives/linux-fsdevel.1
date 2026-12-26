Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263867;
	b=uQMqSWlcsqedl4yhYquD08kCeiD6J/lO4/Qkgj+lxDBA1q8YZCkJNJh3BbRetdEcyrbl
	 mAuH5daZe2QB5t0b10SDSHRFCMSpMJnpmUimzrmthtcKrLfLbpm1WJjlMPKaDRwKHW15Q
	 Ep4mPCNvHdgKmmYmUmkVEuSB0rfC3CYSUpnZUrLb5yROHZ3bL6u/z0UlGvQ6evPpHxTOv
	 2P0DGPDykNo73mbZUArgYG9l1S2+fwn10WBXcadXAtFFafmjAz+2af8BlUMPOafxYL2/S
	 NACGJne9eMpW4HA48nWD4kqOdRRfhDnda1T4BDUvUuNlsL4Oc1A6aY4TbJ3Srfd9PGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+8P4ep5mnnF74OiUowOJGSWF0DfQOsK9Y2NS1ZtGTQM=;
	b=3D+m/5NrMaXakNh9uK8iwrTdZpc5mpr+YflNC8XCkQB8rGmbvrnVxHth8fPW4sZkABj6
	 dR4zbeOg0KoMOUkh9WaQb6edwuzDEy+kNSxdRXMGBIAhH5qMt2cX+hiShg/39SXGzU/M0
	 xk22FwL/vHYwAOcD3STEq8Ww2KVcEFQxNgbl6tcQw3t8eiOsqkq8YRjOSndkmIbGkV4de
	 CwF37Gf2zHmfg9DfUPk3WMUvSzF8k120f3Ox36eb0JacbSE34AOEXf9ELv/4LEzNV/uOu
	 oisG/B8/k5Uh30oeYp5VSLAR06mN/OgvlHotOpavfBptt1EagO31B4/7jYlAI/Ywq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwQhAiHI;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2E6606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 05:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwQhAiHI
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so4209505c88.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 21:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263866; x=1798868666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8P4ep5mnnF74OiUowOJGSWF0DfQOsK9Y2NS1ZtGTQM=;
        b=uwQhAiHIovEagWGGWkxXpLe2BRzNp7GFTVUWB6A1o/2Tdg8YS7QhTnegeyfd9T163z
         94kHdK8vJ9P+E8D8+6zV5R3uTrKezulEaGDGIV1ANLzl/EZSBPL3VLmMu/goUG40+0nQ
         /0QjAX1XWc1z9jlwIJYHAreMkixrcQLqW12tMnrEhevyEreh/wgZW8Ifl4OpMWbul6QJ
         L+zXE6TX1JhZ0EAp+PswnHDfl5WWitBeXdq7gyyYReFv3zxMzBiSI6HCf1+BcFYAVks/
         zQYYvOJCjc810lmG1kwhtYP5g/01EHGae+hjdQz3nIJl9ZPEd22eNutZqAF4cSq1ZJbt
         gctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263866; x=1798868666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8P4ep5mnnF74OiUowOJGSWF0DfQOsK9Y2NS1ZtGTQM=;
        b=EYYSJNG1BUvAZoRglBboAi3XAU/nGCWcHQ6zke1mMz/7RnnE6K78k1kEZ6p3lWNyxd
         43gs74Mn82TN3sKq7kVDIbzfAg3cyINHpVzO9D6KHQ7DJq8zcIDqLbPqbQm7UKsv05iH
         MYecLapi9djPVaLESFdZHB8n8bAa6RWRVzTpMonFh3/Ct3Wu+F2YyUKnK2ktVkrG/H0l
         Wz/c/z3r6pdyhMDi/NCxJYrEfGTGuzQf2Hri2FFVfcgnhEcdZyM+ctfo6vQ9MV585OHK
         Bl3GOHcDb/EvDC31vKkqhMZ4A26zp7dmuGFaoes8Mzer5YwWT5qk9YbGtVpqhTbC5QJc
         AlWA==
X-Gm-Message-State: AB4q+uEUvHJdDlSeSzD3JR0RYxmW+BsyUEhEVAo5I3ieaTwMdvOeEw9Z
	cH/NpwduFirfKJFVkOUNzRMvchZDwze/bJF6CD6xKf/qtsrTSyq64J5cOt2Heq4rYMvs2Q==
X-Gm-Gg: AZFdTZdvQZ7D+BQta53a+yGjNKxoVRBXBztszLOwYGrk4RhhkVl7yjZHdZGcbCpbYQM
	2OGySRF2cBuK97tdxxVIT0L1q0Zy5JzUtyJxgM/DrcIHlS2Yvcf25x+RBXBn9G40fcfJeQ+dEes
	ZEJ49tWF1T8CX4hPvdPGzq7xlxVlng6gXneVgpoUISiW1CBHiFIK0L8L7jZLyP5eIl5zd77guLL
	pu5zZJH+ywr8kY76Vvb8LLhfbQt685CJ14mu6u+dRbIvfvZrUsrNhCoC1arGZwwxDwfhaD0FOaR
	cYQj0GvYxbUMtFhzIbg5juk3ULgNtztEEmCKsNS2jPh3sLYSkgH+JsjsvaG4xxTfySsU89jFKTk
	fGg1z1gZg3f3/k3MFtA2xAbDn6MetCHibvRaCEPE46XPcXsEw4YHQeDxJNrl2etu6J17eB8UlAF
	ZAJwWOX4ozz0bPv9CLuqUd3Ssgwpr9hrcy5H3Hs56j6Gfhg7dkJNr8VvbPqTR1WXfNIEZbviwIY
	MQdD0LyePA2Pybpa7kwYDkJJ7KSokw4sT5j5zkISn5bbsm87JEdJzX2nUeRRmTq+ViTGixvaHBQ
	LrDXfcJ6UFeMRro7xJqZXskxddpnazLBHsyZgQyeSpFPxcEP3RPkr2A1WadFIgz+5okjySPrNXl
	Qx49KR+KVNSTF
X-Received: by 2002:a05:701b:4651:10b0:1c4:2a17:734a with SMTP id a92af1059eb24-1c9b7bc7f2emr12050790c88.31.1798263865764;
        Fri, 25 Dec 2026 21:44:25 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm61922474c88.15.2026.12.25.21.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:44:25 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: joel.granados@kernel.org,
	kees@kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sysctl: drop unused headers from kernel/sysctl.c
Date: Sat, 26 Dec 2026 05:44:22 +0000
Message-ID: <20261226054422.336682-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The sysctls for uevent_helper, overflowuid and overflowgid now live
in lib/kobject_uevent.c and kernel/sys.c. Drop the corresponding
kobject.h and highuid.h includes. The remaining handlers and tables
also need no declarations from writeback.h, initrd.h or syscalls.h.

On x86-64 defconfig this reduces the number of header dependencies
recorded by Kbuild for kernel/sysctl.o from 722 to 495.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Built kernel/sysctl.o with W=1:
  GCC 14.2: x86_64 and i386 defconfig, x86_64 with CONFIG_SYSCTL=n
  Clang 19: arm64 and riscv defconfig, loongson64_defconfig

For x86_64 defconfig, I counted the distinct .h paths in
kernel/.sysctl.o.cmd. The two objects differ only in the numeric
suffixes of local __UNIQUE_ID_addressable_* symbols.

 kernel/sysctl.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/kernel/sysctl.c b/kernel/sysctl.c
index efec2e304..62b5426cb 100644
--- a/kernel/sysctl.c
+++ b/kernel/sysctl.c
@@ -9,12 +9,7 @@
 #include <linux/ctype.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
-#include <linux/kobject.h>
-#include <linux/highuid.h>
-#include <linux/writeback.h>
-#include <linux/initrd.h>
 #include <linux/limits.h>
-#include <linux/syscalls.h>
 #include <linux/capability.h>
 
 #include "../lib/kstrtox.h"
-- 
2.47.3

