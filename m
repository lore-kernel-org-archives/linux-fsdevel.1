Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945751;
	b=KZW6MpJ6NtqXRj95KkAs3JH7GF/H4HAdi6gDoRlF6HPAi1ywcu/SoKyt8wdpKUzBCWur
	 0QIPqf01dmbjCmuwhsWGQQtCi1n73Ha8RF6v30CLRRo2kY9Y2bK3hRdTt9Q/4fERJdF99
	 XGlpC6TYY2otWbd4WNl9oxo1EwkMMtOftE51j0sfRwRxD7Gq97X0USzQHIsEd8lAElvlM
	 Rj3HZx/tDYvKGQ0yNwCI9wbITtC00HK4DqM1OL/YCnPzHmbC1IZ2MGgjqyeKxHFGDgpu/
	 L2utejShC6EnVJRtjssrYVs4mTf+Sb/588uD7kTiIZk7dS8JJF32EEnule5Uk3DUDZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dqCx8hXePXP5sZFikKUpUR6+SHGXu6wXp9tO581eMwQ=;
	b=ZSto+SOpZhGgXjp/BQ0Mjft/B2RahN8PQOGzu5PAehCC/Nme9V6idGvQ2vxnfCPQgjwU
	 KBPQaVHdo7rK1VdO09Px0l8RbtrIS23B1fp+F6lEHZqQKjd5UiXj/At0ONrKhUJP67rQ5
	 RRK/ATaXK1Cr+mhWnrNFi8F85rWHViiwQf26/X/upc1hANa9vNvWbWhmYTjhI6aAovsL+
	 U3oudeCqQQTbC7IFaAAEysfoedKoB2gfZJRaIZteOnLFIyO8J9b/oCocJVaX0qHMohd9q
	 l95uE8jCgTCZvNYxskHMCd3ejAE8ItsWlKpcSOIny/7J7VJvH05akOoGWEXoyW/n6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWbZpjkx;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A825E606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 23:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A825E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWbZpjkx
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so28717eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796945750; x=1797550550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqCx8hXePXP5sZFikKUpUR6+SHGXu6wXp9tO581eMwQ=;
        b=SWbZpjkxbu/bdaEeKQwYs0YMSMRho8zC58KN5IPZjmAIFKGKPYtRtX8T9S0aYG8pZN
         bdycMgr7LXu6udaNXkI4IGmi6d4IiC8dwEmtN4qa907eF6x37BMoYp7gJk+RvmyBcIt5
         xgrDGD08CxG88OBPlbdsS8+TpgnBjrJZ4BWis4vS246AObIcORdx6XN05LGlOpgmFyN2
         ZuEqLQq/ZPiCHWmlCcI5cP/zgRF8j5Q5BQaPGs0HgKApy/sAufiPs6eMhLc90Kqa3LWU
         7ahq3TdE1RqDSbzEG1PKbftoOY88daRW1iejrcYjMBSD6x5NzgFdfa7NAMNYlaPg+epK
         W72A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945750; x=1797550550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqCx8hXePXP5sZFikKUpUR6+SHGXu6wXp9tO581eMwQ=;
        b=vksti9Rjyh7RWnRfEiCtqoXszLzuUXT8y7UeoStJMzUgCdPmdo8IC/PW3aO/oRfuuU
         c5c8KG7ChaKk4b73TNFwBOHkXzh6+52GjH2oBXjoZFt69gZIgg8j+jSiDFXqXJFVMOio
         mE4Ok6oevrGQHcVQPGptl681bWm3fv3BvoP9uoV3Fca0rH8d931FFRXeIEB2U162mUAH
         x/rtTBblWv3Qr77dSZJ11AOinFfgsw8IHG1PL6H7kHeNNP8LNppNsI9mEWrp1TuRdlCE
         6hxI7RazxpnesOdHwCy0ns6Nz6etNB9RngjpSCQ/Ug55huc8wCfS8HH8TsDmBSq8PoVC
         ZkCA==
X-Forwarded-Encrypted: i=1; AL+hErGs9K0S+OFF2mcbHaeS+FUEMC+lIbuewBIZecAfeNhVW8W4t0J6VhqX9dhJ86lbJaZAMwmQ/p2Mu8i/6UhC@vger.kernel.org
X-Gm-Message-State: AB4q+uHWHBlkMw2mZkhjHMAG1Z+9hqCBryEwhkLo8BIyADnmk8gpokAe
	OLy/oLeMSc4ss/cUu0g768dCXe30C4+DK6y/WV1PEz01lKIllfSSwV/t
X-Gm-Gg: AZFdTZeQHHbPzeGl9QJ+YhacjmwcspH7h5QWHfLBVrjJmYplIa4tk+pg9Da+1UzS6VK
	K7X3vjUXjzRrGd3ig4yqY40C+ziKlBSYWnFZ5MOmCsW+RqOBBvNs8OnC/sIb/I6vZImNfI1fHQm
	RW3hsgA1lbcXKp8KjUgs5RnN4MKXKEJrcKTpzl2UCIu9Sfy1Vuwnb7ui4tPKjkiBdL6CvYnDrvD
	NOnivH/9ZEEO0kmRYQUvVTPnJhY4UD89G99f7DRn+75qJiuTlHHPl3j2hHH+Sy0TlExdb6C1svz
	b58srJbaxyRUN31L9FmROr9AjAYsXCouCnb23II/UcNKDil4+sRgUuz9whAECSRT/NfPtMueKe8
	IxZS1routSCeKayj4emBlCl+fHOzDHVrNAYaxQn+IA/I3+fO5z+DrkxMxafLjJEtpfR2GirJ14t
	q5KabxKlKK/qND2MgkrqhNcqF+aZvtk0vsab2qV9tQQCC3ytD1pBRarTwT/2IeJ+oyTZmqkUy8G
	lyBNjxmkuyVzvN/jiNnLPgYiv5cxjzzQzM0ACp47U7W5rbF+VmkpKDzY6ZFg8MKOn55Eb1d4vBE
	xdpK9NMMv8m8ay7bOCcV0MFQIrlNqYYb4TDPeZ0/KHofRrFXd8VGswY+X+b3Tha9t742EIUG+0Q
	RK7ngDskBJIYjjASBaaws15j5u/a73MAjXXZvEzaQTnRsEYPKf6AlYDcEuaf9lg==
X-Received: by 2002:a05:7301:380c:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389e3684389mr738178eec.33.1796945749764;
        Thu, 10 Dec 2026 15:35:49 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e471c692sm955180eec.28.2026.12.10.15.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:35:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>,
	Alexey Dobriyan <adobriyan@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>,
	Chen Linxuan <me@black-desk.cn>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH 1/2] proc: restrict access to /proc/<pid>/timers
Date: Thu, 10 Dec 2026 23:35:37 +0000
Message-ID: <20261210233538.29552-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210233538.29552-1-dennylin0707@gmail.com>
References: <20261210233538.29552-1-dennylin0707@gmail.com>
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

/proc/<pid>/timers is mode 0444. For each POSIX timer of the task it
prints the sigev_value as a raw pointer.

glibc passes a pointer to a struct it allocated with malloc() as the
sigev_value of a SIGEV_THREAD timer. So any user can read heap addresses
of tasks that belong to other users. The heap is also shown in
/proc/<pid>/maps, but that file can only be read after a ptrace access
check.

Commit ba3edf1f770e ("proc: show si_ptr in /proc/<pid>/timers without
hashing") already asked whether the file should be readable by
everybody.

Make it readable by the owner of the task only.

Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/proc/base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index dc3c58478116..91cf64730b15 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -3555,7 +3555,7 @@ static const struct pid_entry tgid_base_stuff[] = {
 	REG("setgroups",  S_IRUGO|S_IWUSR, proc_setgroups_operations),
 #endif
 #if defined(CONFIG_CHECKPOINT_RESTORE) && defined(CONFIG_POSIX_TIMERS)
-	REG("timers",	  S_IRUGO, proc_timers_operations),
+	REG("timers",	  S_IRUSR, proc_timers_operations),
 #endif
 	REG("timerslack_ns", S_IRUGO|S_IWUGO, proc_pid_set_timerslack_ns_operations),
 #ifdef CONFIG_LIVEPATCH
-- 
2.43.0

