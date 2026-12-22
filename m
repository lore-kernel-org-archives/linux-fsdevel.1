Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950548;
	b=q1G2hOrhV2vGt7f8s0QXIq3J3P2LhOFV7vq4EKGAAK37rzce2Tsr3A6LjfdT8mXaE7v4
	 VkvBPbWSizWz2yEPxvHvDgIwLqVYpmKebWo8y8h7rwo1pHUW04ENzfWuJ44IC5GQtpa06
	 tLIqidEWvb2Eo2cM4hQ4tW3i16mLcMeQiMIPmGbXtgV7ffQw8DY2JxeYLkgQbIgVEaT6f
	 Q9HrN67V2JmOYF+qGitdQOdPAP5ARxRugMpCNZVo1W7rNs7ha1p2A99e1W/S0IWDL0F3B
	 GrkWWkc/eG07hKe4mLnkzoMILI9HrJFfByYHUqT17cIRoGzvJag6WTKiI9WZ7tsDbrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
	b=LPpAqEIZ/34N5PdodtLl5qryKOz6nigi6ezTm1QOXKDCspcpILuJzwR4Z5iCfVgBQiKg
	 BLfBMf3GvXEGBJoeQW6GY2Hd3x0bkAzoJfs42wYRQ2w//P0PQDqajHQ3u6Uz32pNYP59K
	 gEpYvqR78qkcI7B0onxYjwPs3f3aDCgKkootd4eG+JIjaacZTAn88VCB5k1TElNgLWb4O
	 i27KVzuxE3JWrPaoAPzF6a5m2Kdx8a/4T29Bl7Jn4zSSgX1cY8s7iLMeM4sJHG/Tod1v2
	 P/ZIW7HPuaVMQEGVJYWnY3jQJGxWV9RHh9RmWEONuhanbanfMLsjMHhiH+O3qQ8VZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y74ZSOhD;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DB5606A334
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 14:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DB5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y74ZSOhD
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so6502745e9.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 06:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950547; x=1798555347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
        b=y74ZSOhDBV1stJ7h/cEfbUuMuHVKR+yjItPkl9QTVxujg/ZEXSGg9nWd0jc6HBPRCh
         ZqUeAK75zr2Q7JJ3HlhjKn2YATDizc6xM64g4utvj5W1uL0KazUTeu7gnR5eS6uDsDXl
         qOvLviv/5DtTR2VPnTe4g0dSSX4wZGWq+fFYbJsOBBH+4b0PmghLYTviycGCrJ18XOsD
         JQ/BNt+DHaZuK0lXYLhOCcthf0knav68sTT32jDKQITCTlIZ2riiif+r0Rs/mJQfMnEq
         XU9rdRZ3pQ4fTkCM9sW/JA9WcbvLF5WowyBGSg/fTXu8h6/z5dQYeqk/UMu1qanW5inF
         pBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950547; x=1798555347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
        b=S9f12Rhl4ACA1IcjP13gFUxQ32MLSPAldk7cD3Y0S8LNaU1U+XalOsZr6ste9oon+P
         GrEid5A5GFFzZ11pCuyCP36Otlr7VADPHax58cSyO10loQfJQz/u3vHMWqzOZHSzV+75
         YB8YU2FRnjRfX0IabWnzUMjlMgiK7TQTQbykYhk7l/lE0Bh6JVs2IjYd5g4dk11f7eBh
         PDs7dhhsutHVa8uc0vBu++R5iW1ZyaHf2zM2mCFLhOWhL8tjrex+a8BNsFxN3YBs2LGH
         cb8zbC4Qg3zfVYOU3vxe8pv+TsXnSf54YTTpD6BXAP43/2ueZCaV6bzn+KvYlGjSaAoJ
         RoFw==
X-Forwarded-Encrypted: i=1; AL+hErFdpcqtCzE6sEfdCWnRYdleOggUaBF3MyJ2vkM1lme7e955MCCnarv1ofEFO8KYmacbYUATp5fhbyGB8r5j@vger.kernel.org
X-Gm-Message-State: AB4q+uGHUXu7lqFsLbJxAduk7/SF7MK4u6INA7QPIKGhqgyyMEVeZAfX
	WF+AQib7JPmxcn0KXeV2I+dReWOVUhWzUh9TzGJLy7xzQkPfNjZyFXJxrNBij9g5grM=
X-Gm-Gg: AZFdTZdl6C8GTRUvX1TMHwNbH7jUGOXTzdOJMFRE1M0QUsDLtdL0QP72D4bRaUty8gc
	Mu4qUymzyWagRytWbDAylugW+ObM/h20PFCyQAWcxTHzYPZEp279/4+B465lHnNPl+0K0INfMMs
	owL/UBSAeLrmYtieY8cUOy+CNpmrtjr7LR2Sk8yPKlK4dI+pf89AiL5SEghYGiafg6vFMDrDwyN
	g55GONRq9NUICzmB5QiEFw0IOwk/1bvCMwLXgXiCRFIcxeThQtdLZaRlBygx/FpylqZ774/mxcd
	560YGUYFscV+jKA1yvOOFQNvlhabJGGSv+PPp6B+nUSG7l9XSo9/1iTQ/ewFjqAcoa0H8Jply5C
	NlA/F+b/xlCsP98HDm37MKTVMw8LqTIiH3mRbP/IbIBgwOg43kjAHktk9HZwrR+LSu/Rbh/KahP
	ck5vFuu/dyNtJlgbKJyoyqlhA3xzoAgJbBpRFWXrZ81qBzqeUInGGfb+ge+dPpDN/cpAaHp6f5v
	e6i4ra6anxsERVXsS4ghW9MD+R9wJDGvb8AI2UIN0Y/2iMUxL4NYLiBGD+iMWQwpd2SAaEqkdeG
	BGt9vvVcJ/EVohTYqFkVVQP8KdaOR6kXue7pA4/rWkEoqmBF8dbCRmSU3StnUrJjZcWmWdsxTif
	jY9t612QRoWiYuW46Qzj204QMEX7lZmFc
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr41905475e9.30.1797950546508;
        Tue, 22 Dec 2026 06:42:26 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm273439815e9.14.2026.12.22.06.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:42:26 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/proc: fix spelling mistakes in comments
Date: Tue, 22 Dec 2026 15:42:22 +0100
Message-ID: <20261222144222.63529-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Fix several spelling typos ('exeuctables', 'resore', 'ioclt',
'modifyer', and 'priviledges') in comments across the proc selftests.

Found by codespell.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/proc/proc-empty-vm.c  |  2 +-
 tools/testing/selftests/proc/proc-maps-race.c | 14 +++++++-------
 tools/testing/selftests/proc/setns-dcache.c   |  2 +-
 tools/testing/selftests/proc/setns-sysvipc.c  |  2 +-
 4 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/proc/proc-empty-vm.c b/tools/testing/selftests/proc/proc-empty-vm.c
index b3f898aab..26687fa76 100644
--- a/tools/testing/selftests/proc/proc-empty-vm.c
+++ b/tools/testing/selftests/proc/proc-empty-vm.c
@@ -363,7 +363,7 @@ static const char *parse_u64(const char *p, const char *const end, uint64_t *rv)
 
 /*
  * There seems to be 2 types of valid output:
- * "0 A A B 0 0 0\n" for dynamic exeuctables,
+ * "0 A A B 0 0 0\n" for dynamic executables,
  * "0 0 0 B 0 0 0\n" for static executables.
  */
 static int test_proc_pid_statm(pid_t pid)
diff --git a/tools/testing/selftests/proc/proc-maps-race.c b/tools/testing/selftests/proc/proc-maps-race.c
index bf4c5073f..7c617c465 100644
--- a/tools/testing/selftests/proc/proc-maps-race.c
+++ b/tools/testing/selftests/proc/proc-maps-race.c
@@ -608,7 +608,7 @@ static bool capture_mod_pattern(FIXTURE_DATA(proc_maps_race) *self,
 		return false;
 
 	/*
-	 * The content of these lines after modify+resore should be the same
+	 * The content of these lines after modify+restore should be the same
 	 * as the original.
 	 */
 	return strcmp(restored_last_line->text, self->last_line.text) == 0 &&
@@ -942,7 +942,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_split)
 		first_line_changed = strcmp(new_first_line.text, self->first_line.text) != 0;
 		ASSERT_EQ(last_line_changed, first_line_changed);
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr + self->page_size,
 						  &vma_start, &vma_end));
 			/*
@@ -965,7 +965,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_split)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
@@ -1033,7 +1033,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_resize)
 					"Expand result invalid", self));
 		}
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr,
 						  &vma_start, &vma_end));
 			/*
@@ -1054,7 +1054,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_resize)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
@@ -1122,7 +1122,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_remap)
 					"Remap restore result invalid", self));
 		}
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr + self->page_size,
 						  &vma_start, &vma_end));
 			/*
@@ -1145,7 +1145,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_remap)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
diff --git a/tools/testing/selftests/proc/setns-dcache.c b/tools/testing/selftests/proc/setns-dcache.c
index 60ab197a7..70389832d 100644
--- a/tools/testing/selftests/proc/setns-dcache.c
+++ b/tools/testing/selftests/proc/setns-dcache.c
@@ -50,7 +50,7 @@ int main(void)
 
 	atexit(f);
 
-	/* Check for priviledges and syscall availability straight away. */
+	/* Check for privileges and syscall availability straight away. */
 	if (unshare(CLONE_NEWNET) == -1) {
 		if (errno == ENOSYS || errno == EPERM) {
 			return 4;
diff --git a/tools/testing/selftests/proc/setns-sysvipc.c b/tools/testing/selftests/proc/setns-sysvipc.c
index 903890c5e..d03aa4838 100644
--- a/tools/testing/selftests/proc/setns-sysvipc.c
+++ b/tools/testing/selftests/proc/setns-sysvipc.c
@@ -49,7 +49,7 @@ int main(void)
 
 	atexit(f);
 
-	/* Check for priviledges and syscall availability straight away. */
+	/* Check for privileges and syscall availability straight away. */
 	if (unshare(CLONE_NEWIPC) == -1) {
 		if (errno == ENOSYS || errno == EPERM) {
 			return 4;
-- 
2.53.0

