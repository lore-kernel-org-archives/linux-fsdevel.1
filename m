Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110914;
	b=w4XG/31OB3bm1e9b7LJrsud41CIx5hfmuwrVw6z/zXkyjPO6mzjqNkTW3hR2k83RSVko
	 fOfJHtk/RfC0AEZ+rhkbT1BZl8sx2hiKdNwSbpPI7iqtT2noKG3UznaBPNClG/rWhnkL8
	 c6s9Z/rHY57rIhrx+0Sni4W/oj2kJ1vQQGndLMLJ3qDMLo5Oa5k5UzbdJhc3/1Aoz+yA5
	 oW7i6SNqAfaZvcdmb0BrziKKnd172VH8JtMDkl6/KxHnX0H8RDc+aeoeAGMpOm9z5ntWf
	 4RStbzOiMySLsU69k2kJo0sR//fXby9b0FOSaj72047lz2TiHLa6m8f/N9YxcGq4n7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Oxf+g2icGSWzWfxuh5leK3yArJGpxbWxq+mQRKTBZDM=;
	b=M4eZRXqx67KTeEGDewsuSA3JNmcdZprF+ddFwBJwquSAVBSBUw65vMc0UNSTH1DLor7E
	 ThNiDSDurxXvWdACtEZd2dFfoLqpg5FqQ8GciJReUscgzGVbRW94Q1KsABO3AqImEBhuA
	 EwVWaaiuOwCwFf3zS2o0qpLj3/0R03V8EYb4TnyvsH80JlRcho0xWU3bbfthPsC1bq1M7
	 xRhEMt1TV5alhCdY89XY55kCZqLj5/IHEBswoxyYy7fR89Omtz/sVlrNhA4Trqfis+Mtp
	 UV1oYNj3rBINsILabUe6PuMnnASRWVFFM/KgnJza/h0EmEhX83xftMsqtU/9crQhQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrPZ4xQT;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C533606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 11:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C533606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrPZ4xQT
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d03109f4cso421658eec.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 03:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110913; x=1798715713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oxf+g2icGSWzWfxuh5leK3yArJGpxbWxq+mQRKTBZDM=;
        b=ZrPZ4xQTxfDTRDggvUY3TU2ZgrGA1Vr5ghQItV7KTIT5mXdyk6llOZp8LfrT0H70z3
         bUhoWYSQ8LMgBP94nJXmv8tUgjkTN+PoQ2hLICStKcoKiQwryLJ075Cdb/BbIwYjithJ
         9yuD+9oEUJy0xZsZrvBRiGVC9qloGXl/1y0W2zgnuPRR9cVnUM5mYUxyfEBuEykr/1RV
         pzFLZMqbZEzN33KEjGT+/Fj1dA43qlVFPtD7Tcr4m2bjpEM2LYoaYEp3ZFmSAP2kV/Cn
         R1LYzuo4fcTs1XIJo0tEFT17KtbjmRKeQyvo9i5kR8UXnZATbQtFj1tEm5/MQXVyhNp+
         eEKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110913; x=1798715713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oxf+g2icGSWzWfxuh5leK3yArJGpxbWxq+mQRKTBZDM=;
        b=ANAUmEvOu1CnYunG8+HOTDNfo1LRSQ072sh60O5rvNaFJ0tePgnOUFDuYKfwjfsY8g
         yb4UcQgiM6ccxmbC9VVQZ/UnDqfZ6EmYzwVQJn7orW+2uQX+SvVegCeDc4+BFMT1TsoD
         PyNuyQkdTC8sGHvzybrXR6Gvb3QlBorj/b7mpVMuCD5rnqnuJy9GCp1l2oK2uYyid63y
         +Rlfrj1weYNFwZSfpaODWnyM7iUyKUzIkory4edOG1m+uU8Z5/GwPwwJh++Kk1BIOgqs
         +ufVC35tSrwQbvMpe+obrM4eFKp3IuPpdutdEgUMk2DxBzYTqAIu29UhuPvtHZNIT3gW
         IuRQ==
X-Gm-Message-State: AB4q+uHBaJEKLtp2YcmlpiROW7eiu9fHsp8CUcm/+WqWg7bZ3mCV9W+a
	YXabzCCTnbUbyIyPBqdICyJlw8mmX3jlxEtVlftiZFM7JPvcf3QTZu8BFMm7UaaDg9INWw==
X-Gm-Gg: AZFdTZexxKnYmc4KG4rutnJvEdEUWK4ZRpS0GP6+wwyTQ78eqDK2zCrTSZOcgJSPv05
	n3goBJNN+HhWul97kfLe8JwXKJq0zFX+Vnw81ETZicG2i7r8UGBOIbkwbMvy3pB8+i76F4ZQ/Dy
	nE7av8nBcu0fzv64/ZBUGw8N3EgrcNZ5UcpjZAJRcXWK8Di9RDSD3SJdoVC8rqSIS5F1EMsu7pM
	kWsigxaan+UQbBohq1tT6MrQDhW9OatHZmGaA3yPNzK5pyhbOWJEIxpb2YChMQUYQDHNZa6IsQq
	so9gVRXx6KXO9j8KtoZl2mif0vs1+WnsanE3vp4lSXJGI0vNEXaZID9lTb2yRpv9BYT9sF1xPIh
	MPEQJ6ofPcFaTg4eSq/er90u6ZglCP0i/OPLEN3G9+fLt3N8HAc4LseaYGLQcn/U8IG6fUXnnxR
	iKC0qVTZOwipEGzXp5Cn53DcoazlWD/vA5eHRrtKPbuMTyl9YRk7C+lXqCYgmfz/rcaDJYBt57P
	tgBLQnvJ7czN2U9zyJVZIJ//T/kTJ+gE8YKrLW9r3G5DXFyHUaEDY5Paz+xFPoY8rygknmofd9B
	Z04QUZ9WCibOlsOqcLafOAqxzrQ5ppSygwReBZIuSy96KMy4u5VIu2vK8XCVc1ZkFkf/XDyFHc+
	oy6y1YwEqm2E=
X-Received: by 2002:a05:7022:b043:10b0:1bb:5671:1717 with SMTP id a92af1059eb24-1c9b893cf98mr8585976c88.26.1798110913177;
        Thu, 24 Dec 2026 03:15:13 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm51427557c88.0.2026.12.24.03.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:15:12 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] proc: stop emitting /proc/softirqs rows on seq_file overflow
Date: Thu, 24 Dec 2026 11:15:09 +0000
Message-ID: <20261224111509.803325-1-xqjun0315@gmail.com>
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

/proc/softirqs is a single seq_file record. With 128 possible CPUs
it takes 15649 bytes, so a first read with 4 KiB pages runs
show_softirqs() three times. Even after the buffer fills, the loop
still fetches a counter for every possible CPU in each remaining row.

Check for overflow before starting each row. The seq_file core will
retry the whole record with a larger buffer. This adds one check per
row, rather than one per counter, and keeps all possible CPUs in the
output.

With 128 possible CPUs the 4 KiB and 8 KiB attempts now stop after
two and five rows respectively. Including the successful attempt,
this reduces counter accesses from 3840 to 2176. With 32 possible
CPUs the record fits in 4 KiB and no accesses are saved.

Tested with 1, 32, 33, 64 and 128 possible CPUs under x86-64 QEMU
TCG with maxcpus=1. Checked the header, all ten rows and the final
newline with 1, 7 and 8192 byte reads and a seek to the last byte.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
I used an AI coding assistant to help write the code.
 fs/proc/softirqs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/proc/softirqs.c b/fs/proc/softirqs.c
index 9c545dca0..d7492f807 100644
--- a/fs/proc/softirqs.c
+++ b/fs/proc/softirqs.c
@@ -18,6 +18,9 @@ static int show_softirqs(struct seq_file *p, void *v)
 	seq_putc(p, '\n');
 
 	for (i = 0; i < NR_SOFTIRQS; i++) {
+		if (seq_has_overflowed(p))
+			break;
+
 		seq_printf(p, "%12s:", softirq_to_name[i]);
 		for_each_possible_cpu(j)
 			seq_put_decimal_ull_width(p, " ", kstat_softirqs_cpu(i, j), 10);
-- 
2.47.3

