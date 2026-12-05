Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796436946;
	b=s9fpQhEbd5BTaXah3OR1KfmepyFqLUXPCxUgxbAOjvOq+wqCxJDljr8JtgzU2M8Uet6S
	 EwpU7u940fYQEfdvJnroMpDzyT9FAD2N/jobZlDzrO1FR4uxJ1bioWoDpousu0jP61iu1
	 yI8xoqe0GcwWm6p6hdK4LD+FHR9fkEnK1bImwy6GTN0x3xw1eUKdUsnf/FlWqn8xG4MIa
	 YS6T5+NJWtpZU2s+pjqvN8LYrN1J+U0y+4w0AB79ZQ5xpLdbQdDJFLKFNVMxjaIZdtJ11
	 94w/uVuubXs02N5KvfyNdYEIYxM0imIbWt4DHYCqTO8/k5NocqWZPJFvJsrHM92YC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DiLVe1gMxpheEZJ0A1BpnArFCYONIPYeErO5H9zSFz0=;
	b=Va2MMvaba7b28MxCCqWWf96mrLxdwigKdA2XTb8z4E9BHekwuGV19MZl7kUYuTzYj7fp
	 Qi7R+MjPof7TPSjxXL4BTEVnh1e04DoGwk4L+u3eZg+5BWfdll3ycwo2ivTSIYqPZOzu9
	 oJAMRxdps6Inepsmwdzy7Y7m3BvyuV6Kup/OoVvIDt3NeiJli5rGGSJssysVlL23fK5wH
	 8hb//RBkPEVVCIOCEJ581uTsSY2W5GiECBhdyVX2lQABSh7jOHbJEcQ87fHsOxOQRqzyR
	 qgCiVvY/8z1BqIOuIp1gwt+SkoqFnIzYxgmQi4eAD15sCY1KibtmnS6MkSPywMC1w5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECkny4KA;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB76606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 02:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECkny4KA
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so611651eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 18:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796436945; x=1797041745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiLVe1gMxpheEZJ0A1BpnArFCYONIPYeErO5H9zSFz0=;
        b=ECkny4KA1ZvApcZhP0/UDzzIae5rt6SWXpsTdIJD6+1olVr/7Ggi3wQQsox8FTWZfw
         JV8X06pnOKPPM4viCLQv+2rE6W4NtCihEMjIxQrnR/s2ICiT579JyeYjGWaRVhAxdObD
         ltZWoZxX85Wt8rogMoWU5kVB91zFXOUqcUCQBLjd1kTgwgR1clOx38ojTqsWcDbXKP+P
         CY2Md1FAGy8LRN48urVsGpZgvxK6TQ+zFmZ8DIoVvXw6WlL347fePx15QZXhPqoSxp6l
         QvNY8dxMaAx07wmw08IdlBQUDwyKV3dDUp1u/nQmV/GmRY/CCp+PBk7Mtnet3/zOGy3f
         f/UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796436945; x=1797041745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DiLVe1gMxpheEZJ0A1BpnArFCYONIPYeErO5H9zSFz0=;
        b=t1rggWIK1ebNyZ/MpaHlOOTFakXf43DsJ27tR+78iJT3QWFK+dbaUOvzOcEe+i0Ldm
         ffYI1Es/lx4r2LD7OAtD2NLwHQGXPd+c/jdfpha8ZPmBpx32qnO7WjhBfa+MR49A/vit
         3nS6FWBXyghq+WtqP4cW19dC4R9BuIE1oFj6fZOqG+HRmqCkmFdg+N7HXz41v4iYsHZc
         sGvGiktVAbkqmGH/la6KN0ABWxJVMVrvw1NMG8b90UA+KBK5VR0oafcIsrJlH6uvAftb
         IVEFeP6LO3jAck2hCHkfF+Vcto3gf59zDj4dFb+FmEpnzCx6fsaYC80uw+TOax27YvqC
         Tx+A==
X-Forwarded-Encrypted: i=1; AL+hErELMcXdOhLGhUVoxA8AGkQE78l0iHTIJpUmSjdHoQkPBWaMF3C7y2ZopgJMSHuiZDWjskf7cKMOc1GGcBg7@vger.kernel.org
X-Gm-Message-State: AB4q+uHqMf/YG5JlQP5iokHSrPKUCfhXlJqkx8oBhZQlWdtJFG1WTM2z
	8enSUmzT5kJZED1WpFXBuqk6QKTAfPYEJBwUYj+UEiphvAbCM4HLnPlE
X-Gm-Gg: AZFdTZcUn/Tf9WDzyblGoPAKb8JThH7KarGrxDNrSSGKXEF+Lqced3XzGVI1JaoJ1vh
	iGlHN0WO2JMtETgXUk3bLREpsg2Y73sTfONZPQ0IXbJrgo+eeN7S0sbIZr0DSFpnmSthW3gwhV1
	+T+z1BSrHEqtNOOhVtU7u/pQjGcug7YaLyr5LlvKZsBmIOP+nb+iaWmVgRvpvHz0KVLBd+3ACPq
	x9LXllZI8a9IlWtXVluCVpnmYjGahg/kNlkxr/vgGd2A7GPeCXYqHNaXkmxtgcp27KBq/lh7Mzj
	Xstixfuq+b3Rl7DpyrOFdGXXwPvJFnDvbp/p6Sf1V2qoZfv9UP/zr5l5xL0zGXYcwu7luZJHOQ4
	vt8nyO7H/eENa9BF3pvfqo5rPLneJ2Qw1Rw1Z2jTPq/tOIwcD/+PDPbf78OrfhTSjEyiHZ8rkp9
	K5ouYnM9UnD7OLKFkhbZkHFJ3ltgZLSzSPLfRLTU3LzGcRt0hjnIfsUoFXkS8RHusNKwaYg37wk
	G1mfj/rQdky4OsofrT8P+7eYY2gzsUs0B2nKmsUkhaUhBOfpOq+EFoKDdB2oajAoX9mt70jj8+I
	WojrHuYZ4DusWuOvZaIrmowI/HLM//zkFZsZJpXQ5A5GZqfyuR3Ti5fKXyTu2ngXBRIwdMkwx9D
	qo63iWiJ3dL+Ns2ZtQLt2Lr6VnFJQLLmHzVwZFX18
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr3735333eec.3.1796436944650;
        Fri, 04 Dec 2026 18:15:44 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm13029614eec.28.2026.12.04.18.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:15:44 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: akpm@linux-foundation.org,
	brauner@kernel.org
Cc: me@black-desk.cn,
	jannh@google.com,
	jack@suse.cz,
	paul@paul-moore.com,
	oleg@redhat.com,
	adobriyan@gmail.com,
	jstultz@google.com,
	kees+treewide@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH] proc: also check the opener's capability for timerslack_ns
Date: Sat,  5 Dec 2026 02:15:12 +0000
Message-ID: <20261205021512.42028-1-dennylin0707@gmail.com>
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

timerslack_ns_write() checks CAP_SYS_NICE against the task that calls
write() when the target is another task. /proc/<pid>/timerslack_ns is
mode 0666, so a task without the capability can open the file of any
other task, including one owned by root, and have a privileged process
write to that file descriptor, for example a set-user-ID program that
inherits it as standard output. The write then changes the timer slack
of a task that the opener is not allowed to change.

Require the capability from the opener of the file as well as from the
writer: check file_ns_capable() in addition to ns_capable().

Fixes: 5de23d435e88 ("proc: add /proc/<pid>/timerslack_ns interface")
Reported-by: Chen Linxuan <me@black-desk.cn>
Closes: https://lore.kernel.org/all/CAC1kPDNf6CYcwJkQKtP2Rd3xy2MwCz9G-z6ay_GEXAOLK1iO8w@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/proc/base.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index dc3c58478116..bea31e8e8520 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2733,7 +2733,8 @@ static ssize_t timerslack_ns_write(struct file *file, const char __user *buf,
 
 	if (p != current) {
 		rcu_read_lock();
-		if (!ns_capable(__task_cred(p)->user_ns, CAP_SYS_NICE)) {
+		if (!file_ns_capable(file, __task_cred(p)->user_ns, CAP_SYS_NICE) ||
+		    !ns_capable(__task_cred(p)->user_ns, CAP_SYS_NICE)) {
 			rcu_read_unlock();
 			count = -EPERM;
 			goto out;

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.43.0

