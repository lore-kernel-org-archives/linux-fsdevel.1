Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972802;
	b=rpBUF7dUV/fI3rox6fgCNo6eAa6Yid+DBx52tPqqkLwoXFFhEtxU/fWc2bqg5+nM7SBB
	 i6nvdQJGxYd7wQsZZ4Ra8PtW5mDTX89JvetxAa1nCb7TXnzTIJpNJ5CbftARnDpe1MmvG
	 wf+stnTGryUQXU+gxj7dUOLDb6w8FVXSy5WQPkKaUz54Rmk7s0fKMylcyyvQJHPMog+cW
	 oATQxnnOOTOkgs1Z5K+rnV2hS+s+V+QWSxfqZWDO2Ztgx93eW+ehcq/PlM4C/JluXfc8I
	 77k9ZkN9JxI71mhvh+5Xy7x9kWdvK6fBFUKEoft9y+GSYtTWcZttLr7b7J0guhxLk7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t4a6wGnvoXMPfqua5Oc+lj+bYZ5LD2yr+3DoyLcciK0=;
	b=V7BvJgTZUHaoSg+HjBEqva0f//ZFbT0gcEs/Q8ov2139F6wJ1ClUIFg+MDfJc/jUeH2l
	 D/QQlnT8kW1p/5j4ATxhbqnCD9o6S3WpvobhxNwgm2QQ7ZDv7iT/wKbA3kJpcbfHk1yD+
	 0JdQRfIbB6nuliZnspTwq6kdIR7bxxy97mXCAHOyJ+cevKRgp7Oscot7dgQnT89AvczH/
	 s5OE7mare7zf8DWn2859A+Zt2enGl2syxyh4470faYne2pZ093VkgZ4/pKsUBlG3vusCM
	 tkYE2pOS5I6VHjUD7eAuz2M03RlkOd5xaNkElIKw511KwA/z0qDXql8xsV2p17GjsnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XuvHPc3o;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E431960A2634
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E431960A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XuvHPc3o
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so2845597eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972801; x=1798577601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4a6wGnvoXMPfqua5Oc+lj+bYZ5LD2yr+3DoyLcciK0=;
        b=XuvHPc3oyEXyPxXX+37UkSxbw7uPPF1+2LHwO/j1bc3FqkVAat51CUdyvs/1uo1uaC
         lJY/MnyHTRWX9usbWA7gB/b6kupoZG1/P5bL7ZrQbZk65xpHbPjANNvY6FCKD5ynAR2U
         yZRz/5WBU+VIWw6PJ/AvmpPfBNyjAXNfQr69hnMbYeMJ19Rn/77eTFMLXgYRjEzLO/nZ
         dEPuW+ukc1ENimrl1hJQqxheZ2xKoVLBPuQQiSDkZa5PttTDsUX2HCXmRYgvh+1HYVbY
         g8+ZzRADtevxQRJY4r3CBbJ6LKPH0DnasT/pw6W/J2Zmi4GiBk3SsKa+vwDMTEnh/rPe
         fiKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972801; x=1798577601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4a6wGnvoXMPfqua5Oc+lj+bYZ5LD2yr+3DoyLcciK0=;
        b=w4hm0jqvBV81eVc/QAb+arROrxENTNjSqoKkav47Sej7tqsgHvRq55dMHNgHCEzyI3
         FD/lJazebBc9Zc6I6kWceMOWUv/0I0bCE/GugU8z/65ge0qyK1/iu/peiRCT9z75DuQD
         HcZ34WDhA8UlZnQ97iAoTfRSUBmA1NAhd1CjqdQE/rBc1PFrqYAoH4XC37W8jwgvKSjd
         WahwUdJpU3Tf8ukbBdEMHUhnWQncHiOQFd169im+bGkvmnqlcXIQ4QZwUQclYI7bN1Ee
         PKuQV1kBF79zaUS9/Xy4ky9HlgQGQsPkE2h7jB0v5IwB/UthLXBpPlVWs2vhULV2Rs8J
         IGkQ==
X-Forwarded-Encrypted: i=1; AL+hErFeiW/gZkvelOw2TBHGVrV9zQSxe26X9+jPVX+8jFpZ7siBhBvichCryJV3YdNtw2krW/5JirOBxQec/VXW@vger.kernel.org
X-Gm-Message-State: AB4q+uGt0AN4we8t4tNXeVCp7AtE7na4MP4VScFDP22wX27a3DBRhndo
	nRQwuCTtwrzIT0v12Yc0G5j2k3slL/E8mDw8bvRqkQyhhRpbhQrRJFWEzql2L6u1wXQ=
X-Gm-Gg: AZFdTZelIrdB6SVTS8eGE5aMsPgYHhKk3FQknLaGhyjFrjml0QAN6AWJQfqKZ/NcpYN
	dobDHIUu8coBEN1NLlMtJYJwxHjsvASCA2jTVhEeBjDd8xQ4ePiuRo4HCblqYODa541V/m8Ucx3
	AC9yXu6oXEQWpo9Idi3e7BwqYwQmUJEytfwRMKk5+GnzxB4yXvzywvD3rEBkM1svknUQ6djihLt
	7L/IP4TC2CNAO3Dos2BEBZg7nsX+Kwns4fE1wT+ctn6F79rMGyD/Jad2H0ldjYSrCg6TZXRJXL4
	ADPC9tsLIH00Qz/N235rhms8ftf79A1RvBi5FaWt08/amL0OWyVaj1UD4mMk21Vmb/kTcaWQARu
	SCATC33HIjVlMHiG/VnHIWGeiVG+ji9LmQEqKaYLNiL0Fwkbyn7RgDm0UPcwOO0kkU9WWyFh24Y
	C2vAyAf0HLzs/zELs2A3I33Zw7/XxOGcXW0Hea3TH0TtjIAoPqHSnKsogiTrSoa5TUttBy7QIpk
	MVGWDj4QawADXd77biqwLrI898KehuIzJ7VARyFdEz/aHFtXIjxshQG/5ydOyIRHOV80KXvaeoA
	bK/Xf2+Y8lhJUO6fwEFj7hihYYkhveUohEYXp7tCMFiqJ70kx9fXOkfPskPuaouZUOzOOXEpiTd
	trBjVM3VnclgOMDPX1av7EcmWA6TslUub3ky8SaO58UDJi2Y1We32oF1QwKGwSHJ2KUoZ9Xotjh
	UfKDG/+QDCLclS3EXMDSA=
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr4259897eec.12.1797972801147;
        Tue, 22 Dec 2026 12:53:21 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 08/13] exec: take ->wait_lock to switch the thread group leader
Date: Tue, 22 Dec 2026 13:44:49 -0700
Message-ID: <20261222205311.269442-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

If a thread that isn't the leader execs, it takes the place of the
leader on the list of children, and the old leader is marked dead. Take
->wait_lock of the parent and of the tracers for that.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/exec.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/exec.c b/fs/exec.c
index 7b93382730ed..48c448afcbb7 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -930,6 +930,7 @@ static int de_thread(struct task_struct *tsk)
 	struct signal_struct *sig = tsk->signal;
 	struct sighand_struct *oldsighand = tsk->sighand;
 	spinlock_t *lock = &oldsighand->siglock;
+	struct wait_locks wl = { };
 
 	if (thread_group_empty(tsk))
 		goto no_thread_group;
@@ -1002,6 +1003,8 @@ static int de_thread(struct task_struct *tsk)
 		tsk->start_boottime = leader->start_boottime;
 
 		BUG_ON(!same_thread_group(leader, tsk));
+		wait_lock_task(&wl, leader);
+		wait_lock_task(&wl, tsk);
 		/*
 		 * An exec() starts a new thread group with the
 		 * TGID of the previous thread group. Rehash the
@@ -1035,6 +1038,7 @@ static int de_thread(struct task_struct *tsk)
 		 */
 		if (unlikely(leader->ptrace))
 			__wake_up_parent(leader, leader->parent);
+		wait_unlock(&wl);
 		write_unlock_irq(&tasklist_lock);
 		cgroup_threadgroup_change_end(tsk);
 
-- 
2.55.0

