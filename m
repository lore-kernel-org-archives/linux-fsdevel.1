Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048742;
	b=oFnJofDeYdHmK23WEEvTj/9bGm0BvrjmnZa3JL2mq/ZWc+3Janq4E7//x6DKVYv7lJ8l
	 Ehzr4wsjsUOaFlbMiZ2S1c+F6/CN2p8+QdtEM49/+ObxWXHHtnOYsvS0+oNOSewkmUJxX
	 tTZ6Ayx4PwuVvbGA1Vd7EX6wdyFM+JxwKDIIui5yOOyLDQHnUrt6I+IZXGwKek3PAOBoV
	 w6s+Vkq2+xLTY1qr+Z2JJgGlVFSpkJSziPKykBczS1t4r0Zk+9/4kjYqYpxGJdGg4zDQ8
	 fZfK9DcNUywNILjSebrB6CxdNWxMshMJuUHg1WMAmbL2LAEd63Isg99mPKaIYUgjbUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
	b=buCuywsJ5goFEInyaQL+mZ/Mz+mmFJRSbwWzIxfrh5dSRbu8EqiZ+n2Jh8RpRXFcMhrw
	 Eo2Ow/HDHD/V/80FOtg46O7m0sOnVgrjUGNZw++ixfvMQRoCTE9odJMnXN9RlOT7WrkkX
	 RFQv2xg3kBadRj30bfQ8ZbD2Ecc0J7X+8E/Xwp4EJ6HfQXQVDP/aCegsRI/9fMV3IK6jG
	 8Vn06Iyr0OpnuN/e/35d7mOEQiVMO5IAU2z5Ag7inZYGmzygTxbCNiRdmhlIPD/zBq7qX
	 c7InOddRvlDml4quTs5WOmOhZjMqgnCQcX3Wyh3RyJqtg6Oi83RSfkUEkw2OUHUXQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDB47ZFm;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9244E606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9244E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDB47ZFm
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so2421177c88.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048742; x=1798653542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
        b=rDB47ZFm/Hd35xSe5kbtePZU098g0jKzTkjt8G1FiNl1TA45Fhla779X3cNv3rhSSc
         EXbDaIbxvXeE4FAi0xc3ZkIBbWasQ9M9sgfBbwAaSZU7CsOqAVvXuBtV1VwhQa3hnHGu
         i+c2HcZymIkd8F2cHOIoKNDQkJETIec12gTbXGsHJ91zTjyitLkaIIbjFT+adwfzKrgr
         bymxh60ilhzQdeO++9ChPobbJdnNFeQSAzgxZ1I2qXe4pFCZDfDbd0KnMSDCLdwb8HGJ
         iU2M0yT/iiwcOsQmEWeNJnE60e3T0S112wjZcKez3VEcesaH2CFbLdnqC5OvgegvJ7bM
         dkIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048742; x=1798653542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
        b=0wbJife7a7wsQvPIIDxcxwep7Xl9UezkFzca0S41BcZH3Q0dr3Ff0WqlIZcJwcBLrT
         xk24sheWpC57NGReLd2PrtK88mU8JQKVJZSwfxxAITAzuIi73BCc/dy4fZFgoYMOplQm
         UrsVAwWwbsan8V8Ocj5hRVli6Cir3RPJVm/vzIxtUUzHOq5T9TrSThekMgsb+jdvjEgK
         /eXuipdVCAanamv3yV0pPa5WU5Up4tWUnWBujvbaadQJ5L0BsNhtAs0gFkSE8oE4M33h
         17FzdROo+QtNaiiXr6q0B3OX1dT9lBbBSQvXOZZsTJNSJWtglLZzlXwZ8qiz2MCLSYor
         7dGA==
X-Gm-Message-State: AB4q+uEjA465lAtTGt0rvYoWV91xpdXqhY9QwEm9Fd8NFclz9/rhGnjj
	EeZlzgJDw0UndlGVhsH0Xl+kugHEYvKvhfeBWDF4aY5CTED5s//OdwoX
X-Gm-Gg: AZFdTZdKrNuOVuXPdhdlo6w7x0cDr3O8Jdcvra7i6Wu1lqGIIziqM2eeqh9UmlFL202
	vX4SgzAb3ZWLXkevAR2ovxKdDeXiU5dmRsuYMd135qDetx7C+BjsmeHg15sCWjIyNsrdFz0lgtv
	cBivNwRg5PT+Y2gb0L/YFlKwpJDoE5w4ARdXi+C82Loy8D/JG1Wtpu8t+lD61jjSp2ZK05KLOcM
	sSQgx9Jw60qM+OpDuliXFze/KzdaK5zMv32dUCXPSBCKr86bfHeuul+9RDE4IflRSmkyQwPClst
	/yCYhvk2s6l81ItGT9jL4ccJJnKGP72USaYsX93GJjMi5K47pks4CFH71/u2qfVKt/qkqILqmJ9
	/tnllLsm5YQES2wTd/TI6hKiS0886yNKmjNqzOPkULC+D00PTVJAZVkR3vCtMQ4108QC5v3tWXG
	GejiZtOrz/Cpuda7uWmOC2IPJV9Z/KT6YjcylZJfhdb4VC3UNYUTUt1Xc/oYIeefj4rPo5C0hkG
	hF89zbzF6PT6zmbmqVRL2Pr+HQZO4iN7Pmmtr0jB3afE44eIIvYJJNc//umyrqB3rWLue3ddV+u
	DnXlpqUdGW+xZs81MqDmJXx89imk6W7pOvyaFHdigPmWwbFJMiQHHRPZAXmhXeSMzeiNrHIbSU+
	imU0NWVDUj1lQ+fK65EUIpEUWAuf8pmB4lDrx
X-Received: by 2002:a05:7023:c9cc:20b0:1b7:72bd:c9b8 with SMTP id a92af1059eb24-1c9b2109cc6mr5631418c88.4.1798048741601;
        Wed, 23 Dec 2026 09:59:01 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm42125543c88.13.2026.12.23.09.59.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:01 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ntfs: check attribute header length before reading length
Date: Thu, 24 Dec 2026 01:58:56 +0800
Message-ID: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The do_next_attr_loop label in ntfs_external_attr_find() only verifies
that four bytes remain before reading a->type, then unconditionally
reads a->length at offset 4.  A malformed attribute record with only
four bytes left before bytes_in_use reaches past the end of the
resident MFT record and triggers a slab-out-of-bounds read in
ntfs_external_attr_find().

Require the full fixed attribute header (type and length) before reading
a->length, while keeping the existing early AT_END handling.

Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/attrib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc..97840cc 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1469,6 +1469,9 @@ do_next_attr_loop:
 		if (mft_free_len >= sizeof(a->type) && a->type == AT_END)
 			continue;
 
+		if (mft_free_len < sizeof(a->type) + sizeof(a->length))
+			break;
+
 		attr_len = le32_to_cpu(a->length);
 		if (!attr_len ||
 		    attr_len < offsetof(struct attr_record, data.resident.reserved) +
-- 
2.50.1 (Apple Git-155)

