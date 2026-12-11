Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952822;
	b=UCc+/SEHsgsWdDfrFcdU6Wyjvln0As+8zp4XERJ1YMxV96OXEvWTbvQQWbCy+1QIGo/v
	 fHlMoQkkn1rszoSEsIHq+/8tb4/yRBJoBlG8wDvGECUMqjT8gaap9KRf5UXWogaP7M6YG
	 jMolw3RubemxFlHSfM6rwF5ZNJUgy9seYiiFnbHWlkA9NvPJkV5bnWir4jP/5wQhvFti/
	 3EGau5rIXtU2ViGSh1c2Hxa7egmCVt76FJowcD7gMTQLZoE5I2yWcgEgAvghPDvfdX1st
	 ey0HmjjVRjrdwPSYqJWFcLHlozcsEGSTo5P+9web31uxp1sEEIDqjyqjCDFlCA77OBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
	b=WAOXWZNw7RvfL84BaTDm+epvMGeUbv1oZn5qVl0ad/W7m5caV2pFIwLDGWy1/PII0KQY
	 uWgzvoTlg5U6RFnkJ6paCPm9xFJfFk/RVjbE9fiV/s0q+RlZuCd9SMQwZjztY4dxIGKSx
	 vpA0jEi2UObrmlwD4ahjeqr5iI9lsNJKfZanneyvbfsY+MHh8Yo5r9g5L+WtEHhYdiKm+
	 hMmhF14ITWmmJ9dYcCJdvsv0eiFWNOOMyp3Sk6HSipKEAg29VeTBZmwkckSACmlIsmnZD
	 ZtQXMQAIpeRjYVio96jdP0aTQKhv3NyWLzG6n/ixpDnXiydc5TDCrCoeBJT3si7eisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVwfyV75;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E622F606A329
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 01:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E622F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVwfyV75
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8643c9b5b74so457442a34.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952821; x=1797557621; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
        b=gVwfyV759yjniNvE8EpawJkwFJnTvdLUJnFdEKWN9HFrKlLWScuTxBBm87sD9w6DYZ
         dHEgoGzNx2VR3OR/7NeKaEDVUEPJFDDEkRhMJSndbZ04uEz5rrPb8KIrpQUNynMhI5Hb
         D7+FLtPEFk9sU5XenyuWGS65sZjSxVa/TzFVKBJ7llmhNTvCnK1/c8HbJGa+aSoWc/gH
         llVNXuGizMfReZMm2x8iZ76sqwrOtNrGnSGOJ3Z/HbWIUGZV7MeIMWs+R6sc6lRaPIsd
         NUt+ZhZqChygdpNFu3PT2JhZyvrtZdxyjcQPmYQmNtV7iRC3+hg/CLaoPgPu4lRjnYTT
         BtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952821; x=1797557621;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
        b=KTmk3D5rom1BxNYpHhcp6KCKUTxJR2UKiVQWXBDsdrGgrJ+KQ4YuVUvsPpwkWfDwzy
         Jpy9eaAU6JoYe53PadaWe0hiCW597OSdCOfYNk0k93s9gIVO2Jvwad56VLR8VnTiMhu0
         OTyjVsjSXXo7uQH/K1HIJFDtUGT3BqOei1wn8SWhYVjTMiF0ZsIfC9DmEocNdc6yqDEA
         OwZkJVu51nh0WhmYh1sMpBax1zQwKR1VHT1fWtX2ySTy84KnJ4d8mezijHjWMfVltC/W
         Rn8l10fkQGj1FeqDdGdPOXKLBulgn7fHmnn56CtIxCFcsfakzkFVa0jNIVWjb1fMN1St
         bjFQ==
X-Forwarded-Encrypted: i=1; AL+hErFAbXg7QjMO2gvDeO8uJSAngWfD8puE06reLE5GL+gRtDhj8LNbVhG45lQNcMf01z/hiRhRFG2UqCbuudwr@vger.kernel.org
X-Gm-Message-State: APuU4Z9/suY9PhMo+rhwvYe3V8vpsM5N+cMs4nPeSXtSCnHyeeWc29zg
	6l53WcRfCwtUbEQKX987IYVOfJMlMDVtLFq6jSFxZpOB5DbrFBk2g8hhzWuGOYDGQFEnmWWk6S/
	MT1Qz6GsFS7apPQ==
X-Received: from oarb10-n1.prod.google.com ([2002:a05:6870:c04a:10b0:494:a4d4:8e0b])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:e90e:0:b0:6f5:a96d:cbb with SMTP id 006d021491bc7-71c4cf2f912mr857988eaf.45.1796952820732;
 Thu, 10 Dec 2026 17:33:40 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:13 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-11-wusamuel@google.com>
Subject: [PATCH v5 1/8] Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC
 range 0x10-0x11
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..fbc3537fc9ee 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -248,6 +248,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ext4/ext4.h                                            conflict!
 'f'   00-0F  linux/fs.h                                                conflict!
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
+'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
-- 
2.56.1.987.g2ec0ab4260-goog

