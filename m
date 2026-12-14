Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228938;
	b=1fC1Gzadhds+uTgqoF2k1LlamTF4nD5cVK0AxOPW6XyXvYtVLpulxRglYzVpbxC3aQSC
	 dRWVbS3AVtXsAzGq69Atac/0NhhXubbJH6wEIqAQFGZt8tGHhDZBzqFk4Kqzlss1x64iD
	 rdNP7tVqAuU73vGNROVuQaNQEa7uVV27bHxZbdNlO6oWQ25ovkKZL+jNt5DjETBAHWkLF
	 bmi/n8sjzaPTQ/XqvPUyb7nRVZ5zRDdpJuF1N5QMhxmHtv7WuuGPEnN7p8b0zjNuKeOBP
	 u1TB1RfsnzNFqlx9HnCEW+qm3F6m5dAQkVZYYM7tVWijTB990Jy++rfCcJ34634eXMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UmYhDR6/kNd7ee9ZwcF7A5Of9hfYuP/W9L5LBHoDh+E=;
	b=25MbIAwY2rRMp+2DWDypIY13w4CZS9vHk1dwpS5ZAc4AgBmhLniNB/E7IDa+dUpUlTGd
	 8LQuW5yE9bYPf7sft9q4MwyczNA/HjLp1ZzBXRgEWXbdnJ2m487vjq7amkNtA+1M947kM
	 SG2JyH7zX+BrdKI1o9AFoTSKpq6U4/O7DKFEE6NJdp6Y1u44rfrCISEiryUoeOh0V0l1D
	 IXPdQjGWdtOgCaewch03rKXCKOWHr7+4msLFzzG5OB/U2VmOFGhAWVHo/AjR9CDV4xL7C
	 XOXxzMXq7pqGUraBefe66OaswIKlapLR1fV3+wCs1tJ6LtOnecojvCUbdBZxs3ZctKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0+BwgSJ;
	arc=none smtp.remote-ip=74.125.82.193
Received: from mail-dy1-f193.google.com (mail-dy1-f193.google.com [74.125.82.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7990A606A338
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 06:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7990A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0+BwgSJ
Received: by mail-dy1-f193.google.com with SMTP id 5a478bee46e88-386c336eab8so2895968eec.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 22:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797228937; x=1797833737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UmYhDR6/kNd7ee9ZwcF7A5Of9hfYuP/W9L5LBHoDh+E=;
        b=p0+BwgSJ4aApk8Rt8cqGUnPcbBFrLwQY+HFVOz2asZb6168lEV//x9koSti4PRITkN
         EEz2NNvX0MYyaILYrItRKcvikSoiK9VmdIS/ABreJxRSGtNg0Hx5ka8kUw0XX4BDA3EB
         6HOgNEJnMPqOM2+vnTBxLc7Knkmyk4iXii4e9nD2tK8Uazq2eJ6c273GxhUyNf/eVhBw
         Ike/2AXGt4uKbxlmMCG49dwDB8f7nkE80bsZYojc1nGknVNGzBlEHOAUPLGC2mfb+lA0
         b3sdzos02iCUx3Hu+JqIq0NmBg37T0QQG2HP7rV2R01u0aqgzRNO1SdMf8KlTMF7eZoJ
         VVng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228937; x=1797833737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UmYhDR6/kNd7ee9ZwcF7A5Of9hfYuP/W9L5LBHoDh+E=;
        b=ZABR0V97C3mny2LbfjbDqty5D0K/mjxMBXxyq/khTPelZkiS21+i3H1K27IBVVfESH
         TgZowQLDx2VUi1S37UF98fn6T9EYkmqSrxCFwUpZpo02X1GGtXxgCIG/oxpmD2Xswtsa
         CWsK72ILCeht3H+IA8A1GMYD2B/S6TQajFSRGHaxXxeFFanOhW2hyg1lzn9S4xrzBrMx
         +/dsJKjR71/RZs1z2GnDNCESCOR7Uar+NEkP3EEVSLv/20amIHrG4d60XlW92HO1ChV8
         dbWEI+GjpMBEtJIkGVkDMqv6OKZcXbbN0iuWk+hWGsBT30F6HFKG7fg8DPxd6eRVeTEn
         lL7Q==
X-Forwarded-Encrypted: i=1; AL+hErFhbLYbNgPG6q3mMTUePKbTabJaqVA6dQfXrOgFGXm3bmW6XuYVZQ+enYI7hQFmDMHLno3bhTwuZeRf93S+@vger.kernel.org
X-Gm-Message-State: AB4q+uGaKOWRzGA1HaDS2fmA045BKLK3dl1Zp6dZA1eVRCYS1RXrx0/f
	SsH/sSXX85pe1ccQfnfFxJCsqqlTCvvjaKbzto1p7TFAZ0/PjYdIiHSN
X-Gm-Gg: AZFdTZfygb96NtBsnc3EtOlAa3U0CYKgl76jU6ns+in63JD6G68Y4oCVLF2fcLBl3cd
	LXzE/X7FgWSCzu0I8kMeip805Ixpj+4YeMW35F2aHIvVPDvNi0N5ZkkZOwwzlPsnOVLFptxKcUv
	gFAfb6e5xt21p5z1CYvHd4GqS/Gh6Mygu2o8V9sE7+ferDWvwIr+yQLbOKiKdlZL4XpLtcIT02Y
	IgwwYamUtDffC0TrgkOZmqANiD5UAVxOMeije3T1zy8kfRnGBD8XTrwWfR3sUNzjPblR+5+A1RW
	tDbRwO1XuDWEaaa+A/4qpnBPfj2Nrk3ROCrsHFw6t7MeAuMql6IZdHgsMkV3VfOEXQu229UiAAm
	8jtUl8NCcWT7urW4PQYJAFaJ7Exm8o7HHYG3ZA7P+N2DHdOIg7Dc4xatPB0e+QVw899fjWaJvTs
	skwPEgrrYc1YkyrsyzREKtHDJ7isd+WVi8qqA/AfwyH6EdSDDJqdiidhLMJZ9nrDVJp1lQZ+OWm
	taMgIXdbuLNHVUdQYfkRR46m9kAMc2gIMBiA4Y4Q3SZB3DToHsXjn9hLviQe0DOlYCDbWiZPbkZ
	n8sIUIEd+Jr/iJ1XQ9rYCgNDOP0XStdW4ZljVsJVWyL52n8zqYmTsu6PumWqLzpM3/xmHvza7U0
	4MBgA4HSVg+UpX3PbCyTPHuaR558TuN8u7/zaiQ==
X-Received: by 2002:a05:693c:65d6:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-389f48f7ed3mr6137162eec.15.1797228936575;
        Sun, 13 Dec 2026 22:15:36 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm29174687eec.19.2026.12.13.22.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:15:36 -0800 (PST)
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
	Alexander Mikhalitsyn <alex@amutable.com>,
	criu@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v2 1/2] proc: restrict access to /proc/<pid>/timers
Date: Mon, 14 Dec 2026 06:15:24 +0000
Message-ID: <20261214061525.98810-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214061525.98810-1-dennylin0707@gmail.com>
References: <20261214061525.98810-1-dennylin0707@gmail.com>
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
Tested-by: Alexander Mikhalitsyn <alex@amutable.com>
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

