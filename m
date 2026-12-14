Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214891;
	b=p1Lyb8ULk4IXwvJ3reBDRvkTp4OUJQQYaD6ku/7ndpO11NlsvgzHfS4B41eK9LtNYUvw
	 l6nJdAppBdRagXYfQ6YTndzrCPNe34KLlAUC4QZNoEkEDKOAWZXCCdveRuh7uroGjQAwT
	 nldJW6X8EqFBEJtFqcWbeRFKL7ScjTAVvhywR4mI46XHoJIp6l6RdLZAD2YSPGk0d6LYf
	 cwy6hCkaNKX4lcTFhVki8c84Pxr6J3c3gC2Ox9NR6YWhll7TqxZJMq801zTC7LAN1skW9
	 GFXIYI6ePwcVb2YPBNK/tBFJ+8CdJMk8Zgqv8Wx94W4ba079ABZg9oae+wVCtiDnLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
	b=iUW8ijD5zd+FluwsJIoLtSiQGGbi/fNi4l0j/b7Fj4cVtx/veuhahP3MtZA2d0wsJWMg
	 j5E6fWGZySpMLAESrnC9f2YIJjwnMt83K6P94PMzNc6W1I0Z8N0q2lsr7aOAx8HCFw+xi
	 pl/xOtudFrezoz+B5mot2f+UfRxmfZvUl5WNgkMrflBo4cx0OPsk5bkeNjJ0D83No2Nc2
	 pfRfeEY1kCP5rz8fXYaGfX0A2XylDPbM/m71Q2UWUu418AO4tdOZBBMX25TD7Wn6FJhdB
	 8G/4fpt7gzjHWTI3F+8GwX2XzNwtvOcmJBdN7vKsg356KAfPq1XDJRPP/iugftQR+dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UzkbTUUG;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10176606A32C
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 02:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10176606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UzkbTUUG
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b608b74904so3341634c88.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 18:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214889; x=1797819689; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
        b=UzkbTUUG3TaZ193U9lZ4icgCiqFSwzTv5p36+4UKug+wg2xl4ozZtYAYKsbkrTxtt1
         EWVuWE6bTF6yAaJdRcDw5DJwmlRuB8HmjK3WoOGl70JiGqwh35iiyY3q1txOk8oMUijq
         kS+Pt0Q5FzcF/YLm9BQluDgftHuwQHHC9mkv7UpZejjEfFOIktbAmrcAKUFa6dg+j7EA
         BALX5gMvtvrbAv9ZQRcNYXcpSdlp/34F4ICPIF+sGK8cUCha9bmpfvRBL+mDdpOTVGQl
         qsuCq7Gy+4y8ag94WORKS1f3ZMjG57qy0D+KVo8m2pyxQVHMrfnbhguCicOdpFpz/u26
         22Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214889; x=1797819689;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
        b=2dNM92keFYTq4L0Szz1QTzegbVGqcgXpW5SUz1FAYy5Es5Xc3ZoWKGJJB1rQ8ysIzU
         +g90b9e0JICZaT7crRNNwHhvHjMXrpSsr3cGvu/OSsLML2wSXiLilygGnnLvDteMifg6
         URW6CpL6LmP6fqVaTy9gNZ/D2V8vyklc6oN6+gX1u0rXrUEP9R5A6/Ghqj+bprtyLzD2
         cMi0aEDMqBpLasPdI5mU4vOSHV6P+5MQxceR1kfaNnXVbNi5wni8YxPwvP7HJ44Zrj8M
         m/MJx3VV+rRWiYa9WMJMWOWxCrI3URxD1+E9s754BEE0Ki1xGYEq+0IKFRNmV0B2wuj4
         j25w==
X-Forwarded-Encrypted: i=1; AL+hErFLG9RC5ZgDW7X8/B9hVwEcHGT9vZpFibPkWEMNx/pjNq/Z15KHkG7xJRYJAbCYxnG+UTDuIlCis+x6pVFA@vger.kernel.org
X-Gm-Message-State: APuU4Z85o/jC4wxMzhcRu6VGNFvunnrVzoJWmBuKSuiDsXmRdggTKj54
	LsLKnyAFIqOpqH1D4LTN7pYx0wv+5IQki/3B9G9nrckQAOH9E995eWCHYWOINhm+hvpge0Go7XJ
	CLz6HyQ==
X-Received: from dlbvv1.prod.google.com ([2002:a05:7022:5f01:b0:1b6:12ea:ca78])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc1a:10b0:1b6:21d7:4140
 with SMTP id a92af1059eb24-1b6252bb739mr3582499c88.28.1797214888735; Sun, 13
 Dec 2026 18:21:28 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:21 -0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-1-surenb@google.com>
Subject: [PATCH 0/4] VMA locking API cleanup
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix assimetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read().
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  vma_read_ctx construct and using new vma_read_ctx_trylock() and
  vma_read_ctx_unlock() APIs.

No functional changes intended.

Applies over mm-unstable.

Suren Baghdasaryan (4):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_ctx for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  15 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 |  72 ++++-------
 include/linux/mmap_lock.h          |  72 +++++++++--
 kernel/bpf/stackmap.c              |  78 ++----------
 kernel/bpf/task_iter.c             |  55 ++++-----
 mm/mmap_lock.c                     | 190 ++++++++++++++++++++++-------
 7 files changed, 275 insertions(+), 215 deletions(-)


base-commit: 1c9340046806af8ad8f7c53b3d05eb4f9dbf8a14
-- 
2.56.1.987.g2ec0ab4260-goog

