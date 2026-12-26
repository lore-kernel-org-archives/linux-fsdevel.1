Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260414;
	b=kVeYcKAiYtjMsEoqFMhtqMbYRaAFrHG0AH1XNroWu86fgGYuSLUmPkrLU0EG+hn6kuZj
	 kWaH1xIt6HnA541EIYzCSJorozYiP9I902VY16x5wysQczCheffXxpY//KZbJgMvAlQyd
	 3UX44GVr+exbqE0umSM3/3O+4Rz5VXdAStI5Hz+MC9d0gWPwKP3CL/ipb27BkJyiY8ry/
	 cREI7iq1F5zkL3NgTW8Ud/Lj4vArcdxlfyIOeWXsX0ZTkd+446+M0PjSKtskq1p4pH9mg
	 rKcYI5oql0spzKIoxtys7/VQo7sdJioxBtXVEUso8+JpP9T/KkAy/ruLtoUdGiVSuvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f5xmua+gcQj4WkTrKQZTsHAPut6AIOiYE6z9Kl7SqR4=;
	b=K/cWS2yPOn9JTFTd3cypooS5jlnSqt8G1ctaFnn0UH09uFDWqcMLL5wCV1g1ruUOfHgm
	 cCUlByBNgPCbwXTu24fuL6GGCQDr6G5F5EytJ/CJfiszWUJq+AfwxRQpVELT/Cj/cZzRo
	 +WKgSJfiia9rtozXzOVlbV7FQ8cRrloy3XO6tp6txKFFjnspgJnVIySJJceWiW7fjROPp
	 FRpd8jdM4KHWPMhJW+kM8wyFtr+E2GziTfWfKQS9qiw8DwHTiVY9NIM1lQ4159IVhpcKd
	 /LO/mg78vtBwyPSMHfEqRfkkoAN5SKN1Tj+vR/EaboVOp1aJvJSBo2e5LDKe3lUZBPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wX0LKGra;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C731606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 04:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C731606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wX0LKGra
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so5962164eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 20:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260413; x=1798865213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f5xmua+gcQj4WkTrKQZTsHAPut6AIOiYE6z9Kl7SqR4=;
        b=wX0LKGraaz4lO15wRSWRqJFybG4+qEi4C6RJABVlSG3jWeVcIeJJANTWk1r172e1kI
         R296+PSx8RwJQmZNci7mfCCoqOlo2AROepjIxr7MuXapjlwIw6u8paUSNX7bRAQP5Cub
         KmFkFUTk6WaLQVgY5Nd6quZe92IkZvBcBIlIiywAo6Qg3BC10vLyJSotY4Zw4J6tVYJi
         nk9Zj4VrtvoIhIsik+N6MIF1/Fm+Hou0VR3V6H66qZwQBtCEx4pSL6J2gkExcCbcOTfN
         WQMjRx3SPuyUkWtRicXcEYsgeGvPidsWb1uvezEEV5pNKySorOqU4tiPoczhwqZuZBze
         /MEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260413; x=1798865213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5xmua+gcQj4WkTrKQZTsHAPut6AIOiYE6z9Kl7SqR4=;
        b=RQpdwF7jWmUrQGjr4trTrhV8Ny8xbzKdVyyCDmyRaE1sFNc90mce1iMhk1qjfjjdzn
         eOcdo6EIE+mYRd24nIWpAJTj8FvOkjbztreInlmE35uDzMUir3Hn7HlaGZfFu+xzn7Bb
         ZbD6JxZAi82E8qK8Qj1riL2smy/MQWUfjzrjTpoZgGgHWFsNNXEk3zLzFfF7irxNj5LV
         Tw7vwjfORff3237HtHxiCDIvqxlrNwmsWNvwScHEbSPy+srIgmaIg1J3xFKfTPwJG4+q
         CNI1N/LvaeqIkvJOaxeFJMiy8nXIPn0xMog8Z+ff0gORKXH8pyxxRx/p7IUGrNZHXSbz
         qooQ==
X-Forwarded-Encrypted: i=1; AL+hErEVadoqwIguKii+toVsivQpXFtliwSZz8xQhpWpIsc9BJtLXV25ZZGBiFS8FPQeljXywp5vhPV26edPpSeo@vger.kernel.org
X-Gm-Message-State: AB4q+uFo7J1rpMpjnNK6bD1uYBtuJaj5I4jAcJbzUttEj85f5fl6WomL
	BFzK+5D6ab9wEdAjW82JKweRoB6Zct1amlOLdceNmOzQu/9xcBlH5WVl
X-Gm-Gg: AZFdTZfihYor5xT510mBQTn501vf+rgI87B/OgjynybGsey2TC3LiolmHbje5bRVhHm
	mQ13d9LRgnJO95aTBnrj/+xyFoCO7GwAjL/M8qBrHICFzvspwNXjzMVek7p+/JSvQDBE5J5oLTT
	vsJ7XmZScW52gl6ehaF4p0pviGE8eO9Bh1g42cuo6qsU2WWvAda0S9i412fOtwa6ChW4ANoWgyb
	GccbqT1ygcLWeKvcEuoFj7MkJHeql5E+ulYqGduZgFGPQyUmTZ9AdzxlbnL6dccMnUNrEsmIOVK
	nIwnn255vXS1LdpFq6wj6nCz1rfUT2j0AxV9ZFh4c6iIW+U+qc1v5czziHHxYYs4jgQEWc48gyO
	0r0H3iC9l9yw83YC1YTQiJkAjKMSh6avwDmdE/n9j3iAR6EeIe1q78rfoh9296ydkc6JoE1skSe
	Mrcg5G/ZpkPRtg4Mmzw7V0+hUJe+mpKQTcdkKraIuBucfPvD5coEcmg3gQYS0AUNkQjeDdg/R2T
	/WZdXfR5tgIvXIdwzlthFB7ctj6moCuUMOwztgwWNjWzTfR21K6PyVEyPtHgkxBRgcLnOYHN9+L
	dHfzWn94ucFa8XfWUsvY/RDyFm8lFi7UYHVHC5FNH9w0z+GgPfsvGrI2MmCEV3N9M3+3LJcLUmN
	Bj1uOuveuVEk=
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr12776170eec.23.1798260412861;
        Fri, 25 Dec 2026 20:46:52 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm14026342eec.13.2026.12.25.20.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:46:52 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Cc: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] selftests/core: test F_DUPFD_QUERY with a closed descriptor
Date: Sat, 26 Dec 2026 04:46:48 +0000
Message-ID: <20261226044648.75629-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Before commit 2714b0d1f369 ("fcntl: make F_DUPFD_QUERY associative"),
F_DUPFD_QUERY returned zero if the second descriptor was closed. This
was indistinguishable from comparing two valid descriptors referring
to different open file descriptions.

Check that a duplicate compares equal, then close it and require EBADF
with the closed descriptor in either argument position. Use the initial
comparison to skip the test on kernels without F_DUPFD_QUERY.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/20241008-duften-formel-251f967602d5@brauner
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
All 23 close_range_test cases passed on x86-64 under QEMU on mainline
(19ccdec18fd3) and linux-next (742bc5bf1c12).

With only 2714b0d1f369 reverted on mainline, the same binary passed
the 22 existing tests. The new test failed because fcntl() returned 0
instead of -1 with the closed descriptor as the second fd.

 .../testing/selftests/core/close_range_test.c | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/tools/testing/selftests/core/close_range_test.c b/tools/testing/selftests/core/close_range_test.c
index 20ecb65e5..b40ece283 100644
--- a/tools/testing/selftests/core/close_range_test.c
+++ b/tools/testing/selftests/core/close_range_test.c
@@ -1579,6 +1579,29 @@ TEST(close_range_bitmap_corruption)
 	EXPECT_EQ(0, WEXITSTATUS(status));
 }
 
+TEST(fcntl_dupfd_query_closed)
+{
+	int fd, copy, ret;
+
+	fd = open(".", O_RDONLY | O_DIRECTORY);
+	ASSERT_GE(fd, 0);
+	copy = dup(fd);
+	ASSERT_GE(copy, 0);
+
+	ret = fcntl(fd, F_DUPFD_QUERY, copy);
+	if (ret < 0 && errno == EINVAL)
+		SKIP(return, "F_DUPFD_QUERY is not supported");
+	ASSERT_EQ(1, ret);
+	ASSERT_EQ(0, close(copy));
+
+	/* A closed descriptor is an error in either argument position. */
+	ASSERT_EQ(-1, fcntl(fd, F_DUPFD_QUERY, copy));
+	EXPECT_EQ(EBADF, errno);
+	ASSERT_EQ(-1, fcntl(copy, F_DUPFD_QUERY, fd));
+	EXPECT_EQ(EBADF, errno);
+	close(fd);
+}
+
 TEST(fcntl_created)
 {
 	for (int i = 0; i < 101; i++) {
-- 
2.47.3

