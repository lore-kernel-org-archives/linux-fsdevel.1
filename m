Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226545;
	b=3+pelNIaoZnxnwC6tHaNxqzMaWQpIoXHMmok/GLB4UOvTeMlBDBWQYVLRhwA0sueh6sn
	 3ZW4UwXD70fsmPZGrhR9zc2IRJ+IxCWA9AvNNfJk7M1B2QjfJu/J45R8c97xpgqy3FjCO
	 MFuT2VxaoqXYAH6jvlen/OvYax8SDdyChWLMG49hYApUl4epo/hdvRhaFvdnH5uAudpSb
	 aulP2cJvccBsz7WUKUHWYu/C9YRo7PoD5jYjRplreHFZPULrYVNFUym6/N+KcxPMrjgOH
	 ryVWheQ4dJqUEMMvlzDs3HwHwSE9KKArgOh26S/YcAsjY+pELn4vO7oX2TD2Tiy8HCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
	b=JV++LvoUOym4611vVihzsWEbh8UUCbISFlepI0xVVoYDwh6ZOlyX2PKUuEozXvgoSHS5
	 0xY/HjVN+TrnPUi6tameabShqIvUsf5cL9UfToVFyFTEish4iwy75vaQC4KZgFpaIt1d2
	 hb34m0Qqp2bCJCHjg7J/0uBOSM/NWjm0g2C8V7224zp2P0zykXSk36d/JFNpSzRa4E4m3
	 nr9sDdzkJ3KKoNhbnHyJSqToA/KBR8LkMqkaOjHvTh7j1j0FPyaDItoRfkVmFgai4fWFd
	 oUzhZxyo+SEm3w10HOGvZ3XA4nybj4XP6kpRrNRHnNNhXLTX0UZSgLEWdh6QJ06+D+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAPBnxnc;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3E4606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 15:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAPBnxnc
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so12662618f8f.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 07:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796226544; x=1796831344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
        b=mAPBnxncYOEr2GBUN7RI5hjLA5wOOqHwfWKdKEA86dplDpyuLpeAm/iplfDX6e9xaP
         FrIR83flug8kNZiFHu+7HX90Mcdvo1ACcvsHJEHRjAixmg1hEFYby61EynRNko1sSDws
         /3JmWcmedw+FSf4hiSGOgMRzEAcgaJxl+mxfHe/Nbiyq8Y7UcS+aQDYEifSIfLQh5aau
         2AALzf0EAUECvAs1BoXl7sITtxtoozKfUHocwBxG+gX/TVbA7KXswsfP0xX9JEzTrnzV
         DJc8am+Wt0j6ZSyH5+rMBNdOrolhqrUYScaE1ap4teJgs/pBdKE4H1lS3K0gAQE+HOHt
         /8mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226544; x=1796831344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
        b=tTXI2GA5BEIq66doc3UHkBKgy6cet+KoF0zcCO5YwlJtYCAt5byd8YCUcvc3xy/UUb
         PdthzHsIhYnI9oJDWpbOZHrrJPESvw/KVNNJuzfJtkkM/8xB0uKxJGYUM7ncevt+ykQM
         BJWKXuqgMLAlpDMxj1/bGTq1iC5yJgmCRgRfqebrTMHXPbSTXnz1olQAn35cnX0ThsDc
         Q3lPudw86n+yduiSQNhtH3hoUOBSG/Ujg07IBQNNEsxboUK2AtD7Gyljk/xQqa8Wweet
         KIS1bI159oEe1jWR5/crLWgFgWVkRRrjiLZwvtpM/enjaIBcXf1Xjbpdzj9ZpzSotKNC
         5mUw==
X-Forwarded-Encrypted: i=1; AL+hErH2QvjMUxda0jyGviRbAw84b04ryQIyeAlWUrUmyN+hztnGH+Hu0SuCZE0BhtNEpz+JxB4yvud3ah4kDGkp@vger.kernel.org
X-Gm-Message-State: APuU4Z8+ZloVH1BTPJYdGl0A7o5hq6L6BfYA0NWdqbXHPV72Qz7QndO9
	zp7GFQ8YPqNZibvAICcvspdbyLb6Rz7fcY2jT/R0i4qBQH6NCzfoz/vO
X-Gm-Gg: AZFdTZd07fN9+q5K/Tgc83oE/6GDBJG5mGHiia7c6kpIqvag+YfCsMqdieWTh165sBN
	0TZ6D1Sjv1HyAPy09SChGECEdM4ufdYF7XB5KvSGTLKiFzXfiOnMMKOyO0eSeyAIuYuUBkh0IpD
	kdwW0dhpkLnnCUyG3udSuNyQfrlVotRdNM9rsmLkeSyuXNCQ55ZPvHQaFzJ7jFemEAKX6yw6WGY
	muYH7UKdApwpgbl5VsbvbdsybjcigIQNIEIwjEZ+otoJMw/yXaYIvwJ6tWsYIQaAuNpK0facqC2
	7nHV0QiYJc9y61wYfVCVvICefeJ1YRkHmscVZwT420KMolBYwvoBOw9awyi5QNLbf0T352/vjoY
	yqo/l5Upz6Ow6lUupB+vob1J+n+hpZsD+VAIOLNpul2HdZ0aBVGMSMYEHsL7RxKZURpSzWsLerD
	0EeRozhHeRW701Cjonl4qJhIx9Rq77R6bYDuB2KOALoyfY21+zEFqFsI0eP+ufBLwra/7wd9QfY
	lK11Bgz6lR0aWovzA+kkL3Nq4tEwj2gaC6nEBfXSMKAdIDNwCQJ3IFt31E2Z72zjtN4MWwitxRT
	a6Sy74cypBLukdve66giE/gkrcpMAfJjkVDt+TAyCfuJV2VH4VXiKUgQ+zAt1NOGKQEcabWR+0e
	/0A==
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4abb3678d71mr74118403f8f.33.1796226542437;
        Wed, 02 Dec 2026 07:49:02 -0800 (PST)
Received: from localhost.localdomain ([102.105.99.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm65369373f8f.19.2026.12.02.07.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:49:02 -0800 (PST)
From: mohamedalibouhaouala@gmail.com
To: willy@infradead.org,
	jack@suse.cz,
	corbet@lwn.net
Cc: skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
Subject: [PATCH v3 0/1] docs: filesystems: update filesystem type, superblock and inode documentation
Date: Wed,  2 Dec 2026 16:48:39 +0100
Message-ID: <20261202154840.26554-1-mohamedalibouhaouala@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124223841.45091-1-mohamedalibouhaouala@gmail.com>
References: <20261124223841.45091-1-mohamedalibouhaouala@gmail.com>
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

From: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>

Address review feedback and correct the initialization
description for ``file_system_type.list``.

Changes in v3:
- Document ``file_system_type.list`` as an unhashed hlist node.
  A zero-initialized node is unhashed; explicit initialization
  can use ``INIT_HLIST_NODE()``.


For context, ``list`` is an embedded ``struct hlist_node``:

```c
struct hlist_node {
    struct hlist_node *next;
    struct hlist_node **pprev;
};
```

The initialization helper is:

```c
static inline void INIT_HLIST_NODE(struct hlist_node *h)
{
    h->next = NULL;
    h->pprev = NULL;
}
```

Mohamed Ali Bouhaouala (1):
  docs: filesystems: update filesystem type, superblock and inode
    documentation

 Documentation/filesystems/vfs.rst | 181 +++++++++++++++++++++---------
 1 file changed, 130 insertions(+), 51 deletions(-)

-- 
2.43.0

