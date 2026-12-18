Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561506;
	b=rUoM1cgBw21Km9kA88fHOBosnwEvz6yN5Mpbpq0qcLnuUzYBntIc15IhuzEMqD8mPPa2
	 c9cY02k9FjPBLe8m6Nvu2f9F0DalgORa2ttRkCbYKXRlyHzt0Jl3jxpc5ejmW3ImDa/Ar
	 a69fdGxklRcJHMZ2WxGwRm+5QkcjsVxUeiMEXy461NR6yK5cxOLMNezyrpz12pWgTkJNS
	 nciwOmhusXdn7xCvY9UxKEXDhxjUmIbboQ6GyPFQetNQeDMsIbtKC/Mz3iWC4KI1YvAZI
	 tcrfqZlh0C0eOJfHmTeiAe6fot2lM5i8T92iIBf/Juu05UMNeKbo9InEzolzfRgSX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lviFCnjeSo39gYLJkCgdTa9JS91RtZZVZHDr1ngcbTM=;
	b=Pe6d9hIDnn6CS2EELlyJ4dtbJrsrInSgB/GgR7hKHgBVCjhT4AR806e93147f9JIbdaX
	 SyspJEd7I21Mr8Cu4rHJhZY61cP4aPvi28gLeOPe4onGtAS5qb6mWpwuA2M9P1HNJ3viZ
	 RcVbJUTs4UcSw/jVA76/f4bQf/Xr5tHU3BmBld5fwUVOtRnL021U7xFju7F75G+VuN5Q0
	 e4y5ts2iXm5wm+3xIMZPeFi/vnEG2vxJVv00xsg4YMmalIDCh7ttOcFjFSFe0Y74WFGxq
	 /jEie0KV3uSXrm7S3EY1fIM1CkoWC+VB9BmmMsTC0OjfmBKh6bUpCCLILtUJXTlINAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1aNWa+8;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B399606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B399606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1aNWa+8
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso2106653eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561506; x=1798166306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lviFCnjeSo39gYLJkCgdTa9JS91RtZZVZHDr1ngcbTM=;
        b=o1aNWa+84oGfSVTcWjaz9wJ+SJcPDnGIGG3Ps03kDt9FhqW3k52ImfNbHu3VESJZGp
         ANwrrEJPye50P8U+gfz/vct0buxWTBNnQGsq0NXL4WLdq84CnbeBB2t/JE7HXSDw+FgD
         +ut7EYmn2HxnOp3oq0kfNDm0uIIdEg5bTfPLDNr44D8JqpNe01e1RmcwMPH4CVIQgZ2m
         cayzLv4J3cBX2xOe6xVZ+nYc16EM6h6YcL48WPwfMtiPvoex8KQDKYn6iYr4Frf7d4QS
         AMulRPAomACg2EErUC8HVOLEA0b4Qw5GPdQ3P8El8rs4Zr/naM3GvLHaoD8rdaKhJNhL
         7LkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561506; x=1798166306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lviFCnjeSo39gYLJkCgdTa9JS91RtZZVZHDr1ngcbTM=;
        b=SAc+4CyI9h+ILmDHlEIRWE1mLhgNjA8n0M1UEzEDtma9uEJH4RSzaQBIbBuTAVVoZW
         mDRfk+fWCl8DwxRPn3atAunx47nUSARaEXFb/5u78gEWYFage0ME6kESD+bWtrP5ipf8
         WziMpiskmHC7udC53VTELIiQ8ucTWIT2I7JcJR5cwXn0z/vq+orfNvLsMrDRcwQH6Uoh
         hEnx1KR8pDdHu1Dur9fudqO6a4AtImP6TzOV5jioUoCo0WAT7POsbd+VkkeMKo5U4oa5
         1F3yhXogUcYMzz5+AqD6qeUTLSz10s1aMWrXpwxQCozTaM7AXj0yObIx6LhXUd0LMb05
         cGig==
X-Forwarded-Encrypted: i=1; AL+hErHpOD0Sb5wjQWIPy8QN8lYlI2qseZNq56ZosaM644JeYsJhqyBrYezlv73X+8kPMZE0Lv89mbEKqxGgSqT5@vger.kernel.org
X-Gm-Message-State: AB4q+uGY675ixdRDXiHVyDbIIy6z53F5YMd2MKQ2o7CYBm7h9UpNvbuy
	acoAUvuYE/B6/B0sO4YGf3Ik8ZyfH4JxdVvQGR48Ho3TfkXwpCxQr+Bk
X-Gm-Gg: AZFdTZf728+96gjKDCgHQyKVShBxy275NyL4Sp374v1bCE5GQamzcqME4RSQbqxy1Lw
	ZAshkEedjJOb2Y9CDgnnIZ8hrZJ2HAeOhPUq2vAhoBDleVLcA0HFRbEWIiHZrRHXnz+qokrQPuE
	gUun3BhV9oJOF/QZnfcXondaXwCK5nWBxThzBbdwy5vbs3ftV4MMZA2opBrMkTBGFIR4sSCb1Ut
	NNOsGI0OQFvtHp12XOlUY4ufz7YVgZ9JoqI8fVG5vMm2RRk6QqWTIPJW5pWuKf7LsDrIPoNBSyJ
	uQQso4AX07Tlh2NUFzXgLq4hyG615EgAwLIUoHhPgQzc6WKO9u8rSgCIRqfr+tqcRk2JxQmatp/
	ecp2hOo6vQwveeJtoohKkzYJDn4C1Jz0vnVm+aa7ks6x07tbl9HwqjqAAyWGs2q/o5HmdeH9VtX
	5u+yW0BsmxGJe3Y+tmKpvF6sDvqqJnybYrz2vB3VF4PjhAR4lsFO6YdzKQ6LIfsdPmIIPcGDKOt
	sCKfPsDefIF/+EjGNLdWNSd331sqOUS8sn9LA3k/gSwgkOlAPBAAvVUZasuLJs8vGyfRijXwjNN
	pCdodR8W5UT5fUZKjXjX62mILDsCfe7MOJj99jMlDd+g8qKW7KparIQl8lXoaSea1Dlt8Y61qW1
	gTZ5wVMHZT2BRprFh0niJjY6l3aI=
X-Received: by 2002:a05:693c:23c9:b0:386:c6dd:261e with SMTP id 5a478bee46e88-38a725faf7bmr4560400eec.19.1797561505518;
        Thu, 17 Dec 2026 18:38:25 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26085568eec.1.2026.12.17.18.38.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:25 -0800 (PST)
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
Subject: [PATCH 2/2] selftests/filesystems/statmount: test propagation in a foreign mount namespace
Date: Fri, 18 Dec 2026 10:38:07 +0800
Message-Id: <20261218023807.81673-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261218023807.81673-1-fanjingbo1@gmail.com>
References: <20261218023807.81673-1-fanjingbo1@gmail.com>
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

Add a regression test to statmount_test_ns.c verifying that querying
STATMOUNT_PROPAGATE_FROM on a slave mount in a foreign mount namespace
via mnt_ns_id, mnt_ns_fd, and STATMOUNT_BY_FD returns the dominating
peer group ID visible in the target namespace, while a chrooted
own-namespace query whose master lies outside the chroot continues to
return 0.

Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 .../filesystems/statmount/statmount_test_ns.c | 331 +++++++++++++++++-
 1 file changed, 330 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c b/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
index c9ef755ff..15eeed9fb 100644
--- a/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
+++ b/tools/testing/selftests/filesystems/statmount/statmount_test_ns.c
@@ -9,6 +9,7 @@
 #include <stdlib.h>
 #include <sys/mount.h>
 #include <sys/stat.h>
+#include <sys/syscall.h>
 #include <sys/wait.h>
 #include <linux/nsfs.h>
 #include <linux/stat.h>
@@ -341,6 +342,333 @@ static void test_listmount_ns(void)
 	handle_result(ret, "test listmount ns id");
 }
 
+static int check_propagate_result(const char *label, const struct statmount *sm,
+				  uint64_t expected_mnt_id,
+				  uint64_t expected_master,
+				  uint64_t expected_prop)
+{
+	uint64_t required = STATMOUNT_MNT_BASIC | STATMOUNT_PROPAGATE_FROM;
+
+	if ((sm->mask & required) != required) {
+		ksft_print_msg("%s: got mask 0x%llx (want 0x%llx)\n",
+			       label, (unsigned long long)sm->mask,
+			       (unsigned long long)required);
+		return NSID_FAIL;
+	}
+	if (sm->mnt_id != expected_mnt_id) {
+		ksft_print_msg("%s: mnt_id=%llu != expected %llu\n",
+			       label, (unsigned long long)sm->mnt_id,
+			       (unsigned long long)expected_mnt_id);
+		return NSID_FAIL;
+	}
+	if (!(sm->mnt_propagation & MS_SLAVE) ||
+	    sm->mnt_master != expected_master) {
+		ksft_print_msg("%s: propagation=0x%llx master=%llu (want MS_SLAVE, master=%llu)\n",
+			       label, (unsigned long long)sm->mnt_propagation,
+			       (unsigned long long)sm->mnt_master,
+			       (unsigned long long)expected_master);
+		return NSID_FAIL;
+	}
+	if (sm->propagate_from != expected_prop) {
+		ksft_print_msg("%s: propagate_from=%llu != expected %llu\n",
+			       label, (unsigned long long)sm->propagate_from,
+			       (unsigned long long)expected_prop);
+		return NSID_FAIL;
+	}
+	return NSID_PASS;
+}
+
+static int run_chroot_propagate_control(const char *jail,
+					uint64_t expected_master)
+{
+	struct statmount sm;
+	uint64_t jid;
+	pid_t pid;
+	int jfd, ret;
+
+	pid = fork();
+	if (pid < 0) {
+		ksft_print_msg("fork chroot control: %s\n", strerror(errno));
+		return NSID_ERROR;
+	}
+	if (pid != 0) {
+		ret = wait_for_pid(pid);
+		if (ret != NSID_PASS && ret != NSID_FAIL &&
+		    ret != NSID_SKIP && ret != NSID_ERROR) {
+			ksft_print_msg("chroot control: unexpected status %d\n",
+				       ret);
+			return NSID_FAIL;
+		}
+		return ret;
+	}
+
+	if (chroot(jail) || chdir("/")) {
+		ksft_print_msg("chroot(%s): %s\n", jail, strerror(errno));
+		exit(NSID_ERROR);
+	}
+
+	jfd = open("/slave", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	if (jfd < 0) {
+		ksft_print_msg("chroot open /slave: %s\n", strerror(errno));
+		exit(NSID_ERROR);
+	}
+	jid = get_unique_mnt_id("/slave");
+	if (!jid) {
+		close(jfd);
+		exit(NSID_ERROR);
+	}
+	memset(&sm, 0, sizeof(sm));
+	if (statmount(0, 0, jfd,
+		      STATMOUNT_MNT_BASIC | STATMOUNT_PROPAGATE_FROM,
+		      &sm, sizeof(sm), STATMOUNT_BY_FD) < 0) {
+		ksft_print_msg("chroot statmount: %s\n", strerror(errno));
+		close(jfd);
+		exit(NSID_FAIL);
+	}
+	ret = check_propagate_result("chroot own-ns", &sm, jid,
+				     expected_master, 0);
+	close(jfd);
+	exit(ret);
+}
+
+static int _test_statmount_propagate_from_foreign_ns(void)
+{
+	const char *tmpdir = getenv("TMPDIR");
+	char abs_tmpdir[PATH_MAX], base[PATH_MAX + 32];
+	char master[PATH_MAX + 64], slave[PATH_MAX + 64];
+	char jail[PATH_MAX + 64], jail_slave[PATH_MAX + 64];
+	uint64_t req_mask = STATMOUNT_MNT_BASIC | STATMOUNT_PROPAGATE_FROM |
+			    STATMOUNT_MNT_NS_ID;
+	uint64_t expected_master, slave_mnt_id, orig_ns_id, new_ns_id;
+	struct statmount sm;
+	struct mnt_id_req req;
+	int mfd = -1, sfd = -1, ns_fd = -1;
+	int ret = NSID_ERROR, chroot_ret = NSID_PASS, final_ret = NSID_PASS;
+	bool mounted_base = false;
+
+	if (!tmpdir || !tmpdir[0])
+		tmpdir = "/tmp";
+	if (!realpath(tmpdir, abs_tmpdir)) {
+		ksft_print_msg("realpath(%s): %s\n", tmpdir, strerror(errno));
+		return NSID_ERROR;
+	}
+	if (strlen(abs_tmpdir) + 64 >= PATH_MAX) {
+		ksft_print_msg("TMPDIR path too long: %s\n", abs_tmpdir);
+		return NSID_ERROR;
+	}
+	snprintf(base, sizeof(base), "%s/statmount.prop.XXXXXX", abs_tmpdir);
+	if (!mkdtemp(base)) {
+		ksft_print_msg("mkdtemp(%s): %s\n", base, strerror(errno));
+		return NSID_ERROR;
+	}
+
+	if (mount("tmpfs", base, "tmpfs", 0, NULL)) {
+		ksft_print_msg("mount tmpfs %s: %s\n", base, strerror(errno));
+		goto out;
+	}
+	mounted_base = true;
+
+	snprintf(master, sizeof(master), "%s/master", base);
+	snprintf(slave, sizeof(slave), "%s/slave", base);
+	snprintf(jail, sizeof(jail), "%s/jail", base);
+	snprintf(jail_slave, sizeof(jail_slave), "%s/jail/slave", base);
+	if (mkdir(master, 0755) || mkdir(slave, 0755) ||
+	    mkdir(jail, 0755) || mkdir(jail_slave, 0755)) {
+		ksft_print_msg("mkdir fixtures: %s\n", strerror(errno));
+		goto out;
+	}
+
+	if (mount("tmpfs", master, "tmpfs", 0, NULL) ||
+	    mount(NULL, master, NULL, MS_SHARED, NULL)) {
+		ksft_print_msg("setup shared master: %s\n", strerror(errno));
+		goto out;
+	}
+
+	if (mount(master, slave, NULL, MS_BIND, NULL) ||
+	    mount(NULL, slave, NULL, MS_SLAVE, NULL)) {
+		ksft_print_msg("setup slave mount: %s\n", strerror(errno));
+		goto out;
+	}
+
+	if (mount(master, jail_slave, NULL, MS_BIND, NULL) ||
+	    mount(NULL, jail_slave, NULL, MS_SLAVE, NULL)) {
+		ksft_print_msg("setup chroot slave mount: %s\n", strerror(errno));
+		goto out;
+	}
+
+	/* Independently query the shared master's peer group ID */
+	mfd = open(master, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	if (mfd < 0) {
+		ksft_print_msg("open master: %s\n", strerror(errno));
+		goto out;
+	}
+	memset(&sm, 0, sizeof(sm));
+	if (statmount(0, 0, mfd, STATMOUNT_MNT_BASIC, &sm, sizeof(sm),
+		      STATMOUNT_BY_FD) < 0) {
+		ksft_print_msg("statmount master: %s\n", strerror(errno));
+		goto out;
+	}
+	expected_master = sm.mnt_peer_group;
+	if (!expected_master) {
+		ksft_print_msg("shared master peer group is 0\n");
+		ret = NSID_FAIL;
+		goto out;
+	}
+
+	/* Retain slave mount FD and original mount namespace FD (> 0) */
+	sfd = open(slave, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	if (sfd < 0) {
+		ksft_print_msg("open slave: %s\n", strerror(errno));
+		goto out;
+	}
+	ns_fd = open("/proc/self/ns/mnt", O_RDONLY | O_CLOEXEC);
+	if (ns_fd == 0) {
+		int dup_fd = fcntl(ns_fd, F_DUPFD_CLOEXEC, 3);
+
+		close(ns_fd);
+		ns_fd = dup_fd;
+	}
+	if (ns_fd < 0) {
+		ksft_print_msg("open /proc/self/ns/mnt: %s\n", strerror(errno));
+		goto out;
+	}
+	if (ioctl(ns_fd, NS_GET_MNTNS_ID, &orig_ns_id) < 0) {
+		ksft_print_msg("NS_GET_MNTNS_ID(orig): %s\n", strerror(errno));
+		goto out;
+	}
+
+	/* Own-namespace positive control */
+	memset(&sm, 0, sizeof(sm));
+	if (statmount(0, 0, sfd, req_mask, &sm, sizeof(sm), STATMOUNT_BY_FD) < 0) {
+		ksft_print_msg("own-ns statmount: %s\n", strerror(errno));
+		ret = NSID_FAIL;
+		goto out;
+	}
+	slave_mnt_id = sm.mnt_id;
+	if (sm.mnt_ns_id != orig_ns_id) {
+		ksft_print_msg("own-ns mnt_ns_id=%llu != %llu\n",
+			       (unsigned long long)sm.mnt_ns_id,
+			       (unsigned long long)orig_ns_id);
+		ret = NSID_FAIL;
+		goto out;
+	}
+	ret = check_propagate_result("own-ns", &sm, slave_mnt_id,
+				     expected_master, expected_master);
+	if (ret != NSID_PASS)
+		goto out;
+
+	/* Chrooted own-namespace negative control: master is outside chroot */
+	chroot_ret = run_chroot_propagate_control(jail, expected_master);
+	if (chroot_ret != NSID_PASS)
+		final_ret = chroot_ret;
+
+	/* Switch into a new mount namespace so orig_ns_id/ns_fd/sfd are foreign */
+	if (unshare(CLONE_NEWNS) < 0) {
+		ksft_print_msg("unshare(CLONE_NEWNS): %s\n", strerror(errno));
+		ret = NSID_ERROR;
+		goto out;
+	}
+	ret = get_mnt_ns_id("/proc/self/ns/mnt", &new_ns_id);
+	if (ret != NSID_PASS)
+		goto out;
+	if (new_ns_id == orig_ns_id) {
+		ksft_print_msg("unshare(CLONE_NEWNS) did not change ns id\n");
+		ret = NSID_ERROR;
+		goto out;
+	}
+
+	/* 1) Foreign query via mnt_ns_id */
+	memset(&sm, 0, sizeof(sm));
+	if (statmount(slave_mnt_id, orig_ns_id, 0,
+		      STATMOUNT_MNT_BASIC | STATMOUNT_PROPAGATE_FROM,
+		      &sm, sizeof(sm), 0) < 0) {
+		ksft_print_msg("foreign mnt_ns_id statmount: %s\n", strerror(errno));
+		final_ret = NSID_FAIL;
+	} else if (check_propagate_result("foreign mnt_ns_id", &sm,
+					  slave_mnt_id, expected_master,
+					  expected_master) != NSID_PASS) {
+		final_ret = NSID_FAIL;
+	}
+
+	/* 2) Foreign query via mnt_ns_fd */
+	memset(&req, 0, sizeof(req));
+	req.size = sizeof(req);
+	req.mnt_ns_fd = ns_fd;
+	req.mnt_id = slave_mnt_id;
+	req.param = STATMOUNT_MNT_BASIC | STATMOUNT_PROPAGATE_FROM;
+	memset(&sm, 0, sizeof(sm));
+	if (syscall(__NR_statmount, &req, &sm, sizeof(sm), 0) < 0) {
+		ksft_print_msg("foreign mnt_ns_fd statmount: %s\n", strerror(errno));
+		final_ret = NSID_FAIL;
+	} else if (check_propagate_result("foreign mnt_ns_fd", &sm,
+					  slave_mnt_id, expected_master,
+					  expected_master) != NSID_PASS) {
+		final_ret = NSID_FAIL;
+	}
+
+	/* 3) Foreign query via STATMOUNT_BY_FD */
+	memset(&sm, 0, sizeof(sm));
+	if (statmount(0, 0, sfd,
+		      STATMOUNT_MNT_BASIC | STATMOUNT_PROPAGATE_FROM,
+		      &sm, sizeof(sm), STATMOUNT_BY_FD) < 0) {
+		ksft_print_msg("foreign STATMOUNT_BY_FD: %s\n", strerror(errno));
+		final_ret = NSID_FAIL;
+	} else if (check_propagate_result("foreign STATMOUNT_BY_FD", &sm,
+					  slave_mnt_id, expected_master,
+					  expected_master) != NSID_PASS) {
+		final_ret = NSID_FAIL;
+	}
+
+	ret = final_ret;
+
+out:
+	if (ns_fd >= 0)
+		close(ns_fd);
+	if (sfd >= 0)
+		close(sfd);
+	if (mfd >= 0)
+		close(mfd);
+	if (mounted_base && umount2(base, MNT_DETACH)) {
+		ksft_print_msg("cleanup umount2(%s): %s\n",
+			       base, strerror(errno));
+		if (ret == NSID_PASS)
+			ret = NSID_FAIL;
+	}
+	if (rmdir(base)) {
+		ksft_print_msg("cleanup rmdir(%s): %s\n",
+			       base, strerror(errno));
+		if (ret == NSID_PASS)
+			ret = NSID_FAIL;
+	}
+	return ret;
+}
+
+static void test_statmount_propagate_from_foreign_ns(void)
+{
+	pid_t pid;
+	int ret;
+
+	pid = fork();
+	if (pid < 0)
+		ksft_exit_fail_msg("failed to fork: %s\n", strerror(errno));
+
+	if (pid != 0) {
+		ret = wait_for_pid(pid);
+		if (ret != NSID_PASS && ret != NSID_FAIL &&
+		    ret != NSID_SKIP && ret != NSID_ERROR) {
+			ksft_print_msg("unexpected worker status %d\n", ret);
+			ret = NSID_FAIL;
+		}
+		handle_result(ret, "test statmount propagate_from foreign ns");
+		return;
+	}
+
+	ret = setup_namespace();
+	if (ret != NSID_PASS)
+		exit(ret);
+	exit(_test_statmount_propagate_from_foreign_ns());
+}
+
 int main(void)
 {
 	int ret;
@@ -351,9 +679,10 @@ int main(void)
 	if (errno == ENOSYS)
 		ksft_exit_skip("statmount() syscall not supported\n");
 
-	ksft_set_plan(2);
+	ksft_set_plan(3);
 	test_statmount_mnt_ns_id();
 	test_listmount_ns();
+	test_statmount_propagate_from_foreign_ns();
 
 	if (ksft_get_fail_cnt() + ksft_get_error_cnt() > 0)
 		ksft_exit_fail();
-- 
2.53.0

