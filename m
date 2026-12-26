Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261118;
	b=ziQm0GMgt41DGfGJRXc2lyIDqpce27jsnlKZN366/DdMRnpZ3AXHvFxbGbnBQPOI43fc
	 SPpVlRdex9nMlAPuq4fOjzo6AMKt3jwQNmhS5QdVALwclCkzEKXXAGM3ew56cK28C4II4
	 8bASKRfTuRVf90NsSwSIMHQQWtgHKKSlZvSkJ2fsgPSspUwVFBLDHsQa0T30ADI6nKw74
	 ZbahNunKZYRz9T91U+gOw4fR4y6S7rQ5gE5CBHZCFkEtSk0v5f1fCghDtXpqZZ6OBmHt6
	 ZNDNF30x+E7g51RQ9ZxTbWO7DuWwNOLRar/TcwlcskAHpkzXQBunDKT65DqJOqrkrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ejt+hQBDQdKxI/9Txmjs7ePvgZVq2IL+U49ss6GfjNI=;
	b=GhoS8PmMIk0+VwyhJumZGdAj55LFIYEx/f330Xxxx8XHN/94ppvThPN/AfkJMRh3fTBP
	 pqJp54sofSWNJLD7w3a1UEWkQx+lFvqlbhSi5WCwr4wiWDd75T65N/mk+WZ6yiS08WDFL
	 GfNvPuSs6mNZN9NJ0ThW6DgaDpH45xSW6Yz1XBeraMjCMtFNwIGBHnpFl0X73RciQMeiy
	 UxwKRc9rJrIjHnVQcT6VyAirG7lUpTyOr1EnemOt7XMv9kLqR/6lZe51774D2vf1cOMvl
	 jS2saRT0vMIJFzYQj1IcF3xmAhF+YthdRU18WD9J1NnHVI+a9OckxDuyi8R36965N0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw1enGWs;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17004606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 04:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17004606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw1enGWs
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso8181550eec.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 20:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261117; x=1798865917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ejt+hQBDQdKxI/9Txmjs7ePvgZVq2IL+U49ss6GfjNI=;
        b=hw1enGWsAwFURD+gYEO+CxQw1aIifhE7bGynJmLNba9bB1o+HoHe3ScBXB3yqLqsyA
         aGxvOYpK9ymoQzx7+7idPbqFT1WdLO6RlYhk2L7yu6ay0Sl4ey3OZasHYr+fQMPGAh9e
         MjgeL0VNkBWPckQBSbxTD6B4aiGpB9AP/COJSwGQzKXP62klhMG9JS1HOoZzo7tMddql
         Ww1ZooSQayyrtlNsKXtkv3JItwXs1YeS+gqGBSwRG5RrKtVZXibygBzUbcnFVhRftMB0
         IN5ueWY+uQn9+glonjpghmrZ4O7OANxS4p+d43UXD1DdcupWQ8RI8WZkfpFbN1PpyxxV
         pcFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261117; x=1798865917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ejt+hQBDQdKxI/9Txmjs7ePvgZVq2IL+U49ss6GfjNI=;
        b=rb7S+sdR41d4kk9goNc1ek1cPOvSyDkMv1qn0kJmghkMM34XFHke1By6wXothh3KzY
         7r7frWAfXR4oWJcmfC0psdfYKdwTxMQauUpv4nEemBgCM5DfOhZ7N48ofZprBYQpZNBB
         d8htzcEyxHpY5ekAalosu8KbPs2EEhlX5EqxJ90Lkpby/aCDH/dIddaNU7KTsD8loVnk
         CftcE5sDyA+T3gsEo4DujIRuX92BjwaXDGUMSd+VyrEm01q/l1RLA6x7pbknWIhVp2Y+
         DwbhevRSz5W/FQ7mb2iZdN7TFrhSeLBCNb2M7wNZcQ8EtEQZ/p6eMRT+snk6R4lNpddP
         PYkQ==
X-Forwarded-Encrypted: i=1; AL+hErGJhFL/idb7Pz4NdArwsTNwGrDTlan4shwSJYGpXxuhwB9nbvsSuM8/1mEcNegrZhC5sreK7i796Q5id6Z2@vger.kernel.org
X-Gm-Message-State: AB4q+uHnln6gfPkbFvvizYDs7Dx1IifFz0hsVcbUucLiR0q8EuND2R16
	fheS6mbF2WHi4J3Yr3Az3llKy6UpYBkMSmNQETc36L8HM29oCdQ9sA9ALZt7nAJJ8yhYfw==
X-Gm-Gg: AZFdTZc1ea1H+SyoOufM5GTUmd/xzGJ6zHaTyStZIRXC+gpWKxE1NpsG7O2XhioGPHL
	XdUjKbhY79dbfiimy8XGGJ0coTApVJ8opK6MCf1AJaLpoTdx5s2xQBtAyHHU6k3ZWmMLbT21ri0
	s1YvsphApar7tj1HrrGKAMFg9G4Mc0/ZKHjcFxJzCwoZe7dkf7yFy5CLHbx9vbGHVYkn5KAjyTn
	in+E6f61JLo2a4v/ExCObUkLT+J+qI8HugDrmMlkQkFNHVeTDmQWVywwErMBzV+7Lh0JOWlo32C
	sytFQRgKhfl9M/TSljv4Sy5AGJbk4vsov+3lsZga3pp+H2K/agYdGPAekiHxe7uLICoJDC8FycQ
	aV/LHxhC+8tHhXzqKj+hEjV6DL4o/BhoMreoeW/areZr/qJctijfECqNxLhcy/kW/RtZ7/nVXX1
	hxWUWYCXlNctu52Kz70z0sWqy1t9SGOa2vJoIUMnFmA2UVjJmHADFVf1iWVl0+XalvyAHCKrLrF
	5XoA+ln61sQ7OW0reTQymApHEzfMpztY4xbaOstGXZb5hzDsoZkVDvNWSzEeVTmGY0/8uDSsizO
	oLteqHwGBuv5Q9QEulRnsgww6fw5EU/EeMbhaVZ4x1HEPGO+gjG1XyYRV6Guw8jgbauEIJyKnsA
	1qcCWBQ85l9X5
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38b27837dc3mr21538408eec.27.1798261117094;
        Fri, 25 Dec 2026 20:58:37 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm30122715eec.28.2026.12.25.20.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:58:36 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Cc: brauner@kernel.org,
	shao.mingyin@zte.com.cn,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] selftests/empty_mntns: Test listmount() and statmount() from outside
Date: Sat, 26 Dec 2026 04:58:33 +0000
Message-ID: <20261226045833.128049-1-xqjun0315@gmail.com>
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

The listmount() and statmount() tests in empty_mntns_test.c query the
caller's own mount namespace. In that case grab_requested_root() uses
the caller's root directly. For a foreign namespace it has to find the
root even when no mount covers it.

Pin an empty mount namespace with a namespace fd, then unshare again.
Check that listmount() returns just the original root and statmount()
reports the same mount and namespace IDs. Both queries failed with
ENOENT before commit dab56031dece ("mount: fix statmount() and
listmount() on empty mount namespaces").

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
All 18 empty_mntns_test cases passed under x86-64 QEMU on mainline
(19ccdec18fd3) and linux-next (742bc5bf1c12). The new test also passed
as uid 1000 on both kernels.

With only dab56031dece reverted on mainline, the same binary passed
the 17 existing tests. In foreign_root, both listmount() and statmount()
failed with ENOENT as root and as uid 1000.

 .../empty_mntns/empty_mntns_test.c            | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/filesystems/empty_mntns/empty_mntns_test.c b/tools/testing/selftests/filesystems/empty_mntns/empty_mntns_test.c
index 1e59e0434..2825cbb67 100644
--- a/tools/testing/selftests/filesystems/empty_mntns/empty_mntns_test.c
+++ b/tools/testing/selftests/filesystems/empty_mntns/empty_mntns_test.c
@@ -8,10 +8,12 @@
 #define _GNU_SOURCE
 #include <fcntl.h>
 #include <linux/mount.h>
+#include <linux/nsfs.h>
 #include <linux/stat.h>
 #include <sched.h>
 #include <stdio.h>
 #include <string.h>
+#include <sys/ioctl.h>
 #include <sys/mount.h>
 #include <sys/stat.h>
 #include <sys/types.h>
@@ -455,6 +457,45 @@ TEST_F(empty_mntns, listmount_single_entry)
 	ASSERT_EQ(wait_for_pid(pid), 0);
 }
 
+/* A foreign namespace may have no mount covering its root. */
+TEST_F(empty_mntns, foreign_root)
+{
+	uint64_t mask = STATMOUNT_MNT_BASIC | STATMOUNT_MNT_NS_ID;
+	uint64_t root_id, ns_id, list[2];
+	struct statmount sm;
+	int procfd, nsfd;
+	ssize_t nr;
+
+	ASSERT_EQ(enter_userns(), 0);
+	procfd = open("/proc/self/ns", O_PATH | O_DIRECTORY);
+	ASSERT_GE(procfd, 0);
+	ASSERT_EQ(unshare(UNSHARE_EMPTY_MNTNS), 0);
+	root_id = get_unique_mnt_id("/");
+	ASSERT_NE(root_id, 0);
+
+	/* Pin the empty namespace while switching to another one. */
+	nsfd = openat(procfd, "mnt", O_RDONLY);
+	close(procfd);
+	ASSERT_GE(nsfd, 0);
+	ASSERT_EQ(ioctl(nsfd, NS_GET_MNTNS_ID, &ns_id), 0);
+	ASSERT_NE(ns_id, 0);
+	ASSERT_EQ(unshare(UNSHARE_EMPTY_MNTNS), 0);
+
+	nr = listmount(LSMT_ROOT, ns_id, 0, list, 2, 0);
+	EXPECT_EQ(nr, 1) {
+		if (nr < 0)
+			TH_LOG("listmount: %m");
+	}
+	if (nr == 1)
+		EXPECT_EQ(list[0], root_id);
+	ASSERT_EQ(statmount(root_id, ns_id, 0, mask, &sm, sizeof(sm), 0), 0)
+		TH_LOG("statmount: %m");
+	EXPECT_EQ(sm.mask & mask, mask);
+	EXPECT_EQ(sm.mnt_id, root_id);
+	EXPECT_EQ(sm.mnt_ns_id, ns_id);
+	close(nsfd);
+}
+
 /*
  * Mount tmpfs over nullfs root to build a writable filesystem from scratch.
  * This exercises the intended usage pattern: create an empty mount namespace
-- 
2.47.3

