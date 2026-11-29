Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916467;
	b=wDIwpQWApAM6kYP2xtgmyH9Pg6IQdYymJE4ni6UkG3i5GaX8RJlOxN9j4Fwy9orr/WtV
	 1OzUJOfyEk3XCbq4QBp8EuR2KjyZeNGhvpreQMqbgEgMDkJ4giZsDc5SoGmqMDQMyDCD6
	 IJBtL34t6i5D82QVFYbvTcl+XaOPpbfIJhPKuTJxI3DwVxRINcmjGnZVFbd4Ewv32stQ1
	 HGT+FNWLVqI2GD9Vf36Xaurrf+bz2fh625aawycar3yP5Uq2eLZ5YWggN5GxE/k+6QvAb
	 k4tniGY16SOc/SpCNvKi5tKAYjTosjQV/CpOaBVRf8thGxa+NtluiQadXOFzGdpW8JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
	b=Tv23EeVdkp4tFxWkBkAAmHqxSfBos8r8YT3e9ui44IXVqUQ/4Z9hGI9cRPN1X2IwNDo0
	 o67cPyrcj3B8Pak841E1h/I5ICWh7DRvurUavNssoo1Si+PFqSvdO/Zx8Uur4erkhBrA/
	 klo5MYvGaOrGu4jMeXfCHttj40/ohR9v/19WvAGOxObYMiVLXeaiWniwsOU0kbgbdZ2wR
	 +j73LkTQlVUu64NNmJaywtav+tnuV517X4M0CYGmnDLazYyQV45zQWdIDRbffJi3QKkTd
	 GWCdBrzOa5bq7XTwxhAO2mjfcA3beyzhDBGkL81cH9YE1orB65W1CTt5HHd3exTOz7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umbC3FB6;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CC7606A32D
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umbC3FB6
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949680e6d82so967490785a.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916466; x=1796521266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
        b=umbC3FB6yB9dvYFg2PDRu+kEavPixCOVOI3y46PkaURQ7sCr2i/C2TwVZQkGyKgG9o
         cSZ7a7WgKCR6z/UKuJRxU1sR51UuI68beLY1WcV4+axck9tIZpAXjSFGh521FbjwBR+V
         V1JRPHSDy9+oJe/PuMa8ftQjhANHC6uQLbEgimyy2KetyUgvhciKm5tSEUTQwO5JOiYc
         t728QUSIZLWEHz/tdXjoG7PQ4eQunYzUcCPYRIHYog6F4ebouV3RibJyHMS7n0M6ur+0
         EViq0Sn+YCBTG6/JbvaQXoqhbuSid7U/XDzfx3GIWQT0UsNKPOwGBElUbxkzzET8nQxf
         cFvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916466; x=1796521266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
        b=hgCmU4IXUhVtTzGfulJkukS2ATfs+OfALns9JL5Ey0WhD3tiX19wXooFZzdrGotVHP
         3SN2Ih6bpwIGkYqFcj1kzw4JDdnC7kiGt8Jpa3WzXDb6MRHLkfM6Is2gP+JTZHDW1opO
         bXmMAtZBPeYLDN2cum4BF37rhzUCiSXn/8g2U2pUghpHrhtvY+kIupc7jO+xF1+1ZNZy
         FrT5+e0bVVUrd3RCxJDyU6ur+xfjYV+fZG64hXWmAFoeWF5YyyC/YOiOEYy0fjaUZu3K
         CDmEwnq/wOQzpv03TD6OV6lbqULqtsnugZ4cpAwWaYq+6y2tLMmt4P4i4pWcB1y34al4
         m1/A==
X-Forwarded-Encrypted: i=1; AL+hErE87nWR2BmWgQeaQhWF/NNuFQbNcZIHIXqEVCaQvfrTXOOKAYXI5CxJta0GhCRJ5kUoo1kIe/OR6JcW9d4g@vger.kernel.org
X-Gm-Message-State: APuU4Z90lVavAD82z5MPvXzdLNNNs0q7qcxt+sjKEniEarWum0Gi/FJR
	b30kNNlRixOHCnokmxBTOdK1vMqGCMzDC8XylozgjJmR1zdTCxrW6vXM
X-Gm-Gg: AZFdTZcvF9yj/dZZW64zWFSlqDqGzxUGdG9QFESSIHudEkYTzF+1kGMN0JbCq64+3tT
	TQ4XnqXFllV/JbjBtbqkgTmT9U/2rLiG4rp71HGO6jkfNsSaNYzX/je2a5xumLcLFyLb0JUXCKC
	b4ijJ/sqy0DiUbGl0BavOrJUG7hkeINKkZmK+kMj0tm/6SSzMjtMibsqmSUupkNZpVfUc9wzTiP
	w53xuuyIm0sU7ifzhY+tXV+M0W44EEPK9/+ESJF2w9PCegbTvU76f6PvIoamk4vuoIOEvGA1Z4O
	51DCJAjTiQRog6T5QjFwPGFogqmlnBGbR5tX9IGhduxiq+50s8YZnJJzJ6lF+iM+xJFQpV3oT1B
	87eACl8X1XMTEyzXQnZQJYrfVBpl8agVRbp2uAaB3gz/0ZBMOLHA1P2B4UVVZmfaHkU6PdOGAig
	pUnfuEP9FaHl4sHZOjryivpdZEMRou4we4GA1JD0pJZDWk/rZhLi2+/dGQHbPhhZHYx6wFID9kv
	tGMnAFrJeJKB1MS5TMqGNOMFk4Uq0xUiYcpanFtqKAsjxVQeksUEE9ZH160X8xSyUh18SJmklOR
	REzUxGj6WkRbdaa8cR739Lfcb/EsBr+r346QlVetqAK2fcey0k0QzJsOcCs0eQylBCSj6pon1Sm
	ACvev
X-Received: by 2002:a05:620a:1301:b0:949:3c50:12e with SMTP id af79cd13be357-949ba80e816mr5307892485a.12.1795916466455;
        Sat, 28 Nov 2026 17:41:06 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34d427sm2160447885a.9.2026.11.28.17.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:06 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] exportfs: name open_by_handle_at(2) in the kernel-doc
Date: Sun, 29 Nov 2026 04:41:04 +0300
Message-ID: <20261129014104.57284-1-ndokutovich@gmail.com>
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

The comment on struct export_operations mentions open_by_handle(2), but
the system call is open_by_handle_at(2).  The same comment block already
uses the right name for @permission and @open, and so does the commit
that introduced this line (a39162f77f49).

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/exportfs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/exportfs.h b/include/linux/exportfs.h
index c835bc64f4fa..78fb7d7a2363 100644
--- a/include/linux/exportfs.h
+++ b/include/linux/exportfs.h
@@ -199,7 +199,7 @@ struct handle_to_path_ctx {
  * @get_parent:     find the parent of a given directory
  * @commit_metadata: commit metadata changes to stable storage
  *
- * Methods for open_by_handle(2) syscall with special kernel file systems:
+ * Methods for open_by_handle_at(2) syscall with special kernel file systems:
  * @permission:     custom permission for opening a file by handle
  * @open:           custom open routine for opening file by handle
  *
-- 
2.43.0

