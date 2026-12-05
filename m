Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477223;
	b=2FuBdc1Tisx3a1Dc0mtDXk5Vqj3Vpv39X+wyXLwSeIX8UjfsIV3m+v6Zqvk/z8P95ccA
	 kK2NZlZYL+NQbinoSACVhKJMSBzGaXCdUnX/ch3lRGaZxxsTKzIwNx+2PhTtwMFnddpY7
	 Cge1KmVVXs+g4HXC6QHmWF87iRHCad8WUIC0H7KE07IouUBCsvA7jN6XjYIpNmkkl8HLo
	 k6Ik5E2ZPqICuoZ0WZV5ZUED3b5ucEYtpsCbKHt69bOv+DjXDVp2/jLuLs1IaDljIuc02
	 S7YelfS9Y9U6W0bLWHHNaKi7k1rxsFTR1t27BfjbkLpdxVKt2FqXzeJi+bjcfTWxMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4R58PJhJxBX4qZijDsNQGlM2QMci1qJ1LRZtbZw0WwY=;
	b=GOAVab3Pm+tJ0V2Cw9vriaZj3co3UDxNZQdyb6I/sPMmO+n1M69tZDEnkYswEKpB/G2C
	 RdrwQOCKH30zuQMc2U7ZGvEd0m+SQmva/WH4DdEw8CSu2HrZwpgcBB1Lz96vW8aYhSv6l
	 XWWNUb+KGxQD8/kzTsMTdYnTHOhI0yqwjWKIo1FZ57Wo5VWivj0HbJ/lgYRwc02rjNzd2
	 jPINWPz9K9ZJ7ld0gfbQ72slYAdeblbPOXfUWnHjgN6Sg6K4cRTZzTJQFniCSiyWdHHJk
	 59tWc06gpYfC7tWqDQLR6pHoNoDoBAEeUHlWIRUBXsLnVfqvQ+9VWpWA3Q7ZEDw3v7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="BwKMcam/";
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAF7606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 13:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FAF7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BwKMcam/
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-851f720d7afso1360805a34.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 05:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796477222; x=1797082022; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4R58PJhJxBX4qZijDsNQGlM2QMci1qJ1LRZtbZw0WwY=;
        b=BwKMcam/iriJWHYmGekHsB0jqof1d2nwh/9WX2F5v0tusDgn3rAu3Z2RIEcf/1R0qt
         E57kNdfSgh9GidUiUA9tL9f5MlDgkaCdMOa8SSylcAAYFJczph9WNn5sGA6NfNJ+drsz
         0Husxa1uUx6uZUMnU0V3JvWfxcrm2EKYyWE+R1pq+fNICd/GNCfGJY8KkJrYS8cR+++y
         F/7xLbAALOnGCdtXpfrI2v0cF5iMii2EYczikETMX2iB4Vo5z6tRqaAlRV4TtYsKIbJ1
         flwztYwbQmvb4f/EOwZvzuMqYX4BktxhSQrRRQMb3gj8atL5rmdBlKdK7Rt8oqiFacxQ
         DDyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796477222; x=1797082022;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4R58PJhJxBX4qZijDsNQGlM2QMci1qJ1LRZtbZw0WwY=;
        b=lliHvE8qDZuzZYRJENXoEOWw5fSFRgj9zYisSwXIKatLgwNvySnBFmEcFR2K+n69ZO
         gRdnqa4SrV9mvMohqM2m/UppESTk5hyMYCxN1iy3L1WemYTXn1LrbjeI3COJMSoMm3Vz
         YEn27AXtZmoMqiNU/5pa4MLUYrIatf4s9EoxrkItuivw+9T2UxD8voItaPn8pbxz0B3g
         BaYQPVZcW6g4AJlDmQb0fHAmXe4jEIgcgcFNN0syC9woehkLOgXFgGkd4AeqpuaDQ+zT
         Gn5Pvp9Vd5AhXsXHmaNCgwo16FpW5Q/d27BUngvyhRExeYdrR9J14ZegCO6gusXmHsp/
         SCAw==
X-Forwarded-Encrypted: i=1; AL+hErG1bqBcdeR2BrxiEsDUlg48ABJ8crijJm9rKeaLdab2SPZrpC4edt1ZhnlhqzL3gqESct6+ULKz8KI+52A0@vger.kernel.org
X-Gm-Message-State: APuU4Z+K8ME/iR+Da+n0bAGCZCy05ddUPJPzzGj1HDipkSsCNatbUjKu
	4kBsQxQ6zdD23kqGwdVrViHjJN7bNnP47adi+mjpqoKHfDHqjP5TRQi3Nqledkzva+0NgyIFLAJ
	hytU13q4YgTuuZ4GMvNd0A15tEIERiw==
X-Received: from ilbdx28-n2.prod.google.com ([2002:a05:6e02:421c:20b0:522:f1fe:e456])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:615:b0:6f8:a519:d930 with SMTP id 006d021491bc7-71bf2049532mr4750781eaf.34.1796477221706;
 Sat, 05 Dec 2026 05:27:01 -0800 (PST)
Date: Sat,  5 Dec 2026 13:27:00 +0000
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205132700.3482493-1-zhenwenliang@google.com>
Subject: [PATCH] fs: order the i_readcount increment before the break_lease() check
From: Zhenwen Liang <zhenwenliang@google.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Mateusz Guzik <mjguzik@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A read-only open increments i_readcount and then calls break_lease(),
which returns before its smp_mb() when the inode has no lock context;
that check is an acquire load, which orders only later accesses, not the
earlier increment. So on weakly ordered CPUs a racing
generic_add_lease() can miss the new reader while the opener misses the
new context: a write lease is granted although a read-only open is in
progress. The lease side is already ordered by its smp_mb().

The window is narrow: the first lease or lock on the inode, a read-only
open on a built-in filesystem, and no barrier from LSM or fanotify hooks
(not audited). Add smp_mb__after_atomic() after the increment.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in the common case")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Compile-tested only (arm64, W=1). smp_mb__after_atomic() emits no code
on x86, so only weakly ordered architectures pay for the barrier.

 fs/open.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/open.c b/fs/open.c
index bb484b0..f3a7596 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
 
 	if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) == FMODE_READ) {
 		i_readcount_inc(inode);
+		/* Order before break_lease(); pairs with generic_add_lease() */
+		smp_mb__after_atomic();
 	} else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode)) {
 		error = file_get_write_access(f);
 		if (unlikely(error))
