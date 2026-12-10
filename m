Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945750;
	b=cbbJyzibQTTRvCTAA8xy992EdFRJY2b6sMASx7D9nIm8UE2kCEJI08pANUpeA0b63oVm
	 xl4cq5K37MHSUbYm1L4Fqatxtgq0JAUONd5rzaLQF6zyB0s7e5I6dimgRpEoicZ9ipt9H
	 QOrCZdAefa+nEjcwesOsbPB0rjMelIApya9h+TnHO4tZnwrL2qHbxOPhNMNLdQwssqfDk
	 w3etLF3yP2bFbZ6PzSkja+Cr3BiUDsUekZpvqxoVeiNbo39067aX3DE9GffNP/wyEmGJY
	 RV0hwwrDL/9BAhU4kMZUZNa/NaBdol8UaA/iV7XGJd157VzUasPCykODBW0YyTiRlEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JcQRcBBiHs03aHTCPh/moqfZfHvN6PCMAj3t1Cbig8s=;
	b=nrC02P8ST8bv+YG4oQ+tHgg6wSuEHPydFuk3qg2S3X3vr0h1hkGmZSp4pENaFwE3eWi+
	 afvngNajmTW+WEJYaYncl9M4ZHoZepF/17s3WDjCgxnhvYLrYP99GHehwFXnqziKpQVNt
	 BFPQtktHOu9NhNPSHz1OviAKGIfuWubt4OP7C9RwYAjwQvEoTpvBlxXrcS7BDF3i7W48H
	 VztFlTLSSnsy18j1HmIVHRPAr13ASjpAq82m0yfQp25jWmn4ibfP7b/Dv6kYjbKiLcsRw
	 zYDeC+xjlQ9YuSWs7xDsilgsEOJEkyojoyzujMeC304PQF94WUZEdotvLHg/uihGXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHQfG2TW;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C33C606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 23:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C33C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHQfG2TW
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so38474eec.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796945749; x=1797550549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JcQRcBBiHs03aHTCPh/moqfZfHvN6PCMAj3t1Cbig8s=;
        b=GHQfG2TWl+j530fzDer36JwPKXfdd7EOjrwdNFJiMcc+w5tsqPLzy0dXS3cw70pUfR
         58NWiUdZRlmYwqvXOBHJ9C3oONYRlj4gyeNzbf/tmEOb1r0p2EfGCJYm12KrH+XkX8AG
         ypKtYarnc78xKmkwNp3fQI1AkoAjLngiVWERvZeJa4TKieD0RGjcfFLnF8gUdjMhjiUS
         UdmEkiw4cxE6auA7BEasR7nvvippduX8DpWx9lVX4tq7Aj3sIrGMfO+H3vYD+mPEyyWj
         k7vnLCNM2VuQggfqKsshUyy/L9Q4AUS7+B9eS2ObhhXvVlAioOaCHqe12rFmDjpdwAey
         HiCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945749; x=1797550549;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JcQRcBBiHs03aHTCPh/moqfZfHvN6PCMAj3t1Cbig8s=;
        b=ap5gKqrNvpg0QYJZ9S0zkzPJdVZUDv/82jko9vbcgMCehUkG3ZonrFjbpoxJDVaCwl
         N3HiCQ47nMOm3RlJElPvBtPz/UaM9qArQQCtztuHtLRxajJx5UVBG+dzaZm2H/xHSK+C
         auLXWgC6u3ulhYK36/v1Q2HSZZnWW/o6cb+dE5/WZd6jbV0uYslQlyemkTbBkh6T0jop
         qjg5pvdzIyvN0HhafOpW0aXYg6Q0MYADCDurk94XzuKRHcU8UmN+s2ck2HYl4FW8iWGy
         gJDANjAPT28QDZPCq4S5qnHFU7F8EyhWrvgVudmHJ8AyFYAG/667hDhiQ/Lt8bsMf6G1
         mU5g==
X-Forwarded-Encrypted: i=1; AL+hErG1rjEAGFVCEBlOta3d/lHfdCIe0K6rSBb+BGe/JG2K5/41bLVC4/Qvi9R1l/OYQbvMR/6xg5H7MYiQnt/y@vger.kernel.org
X-Gm-Message-State: AB4q+uFmtUjvnC6VNYLneh7fMz07/jnawXbSe8MuV9oXmyRmMsAZwdEW
	+qARj3lJQgicNhbU8TaYm0eohvqCrWs+oJfb+rQItgvJ0X2RwdtpgItf
X-Gm-Gg: AZFdTZcvseJlKkJfNSc9mnrs684mP82DZ4EOhF2S0mblPlZUqX0b3lH84dq/rvy5P0k
	nOtfBHq/XFXElKWdY3AgY8xBLnnPSvwB+IqWFjZbHUDfPcrzmyI5JO7EHwJ8oDB8N4CG9jBZoxW
	7CWeMxW3QevFcX00ZSmxp301BczeHU5RcS1UPHXtI36oaThSXUrYUDp3rPwewUr5WUVx1GVhYfr
	V3iH5RhgUZcX0Jaki4c6oUDoq1PZiO2+Ym7XSPBWpGeUsCY/E7NGH2o5A1yx53nw46BS2FJJZM/
	R9o1fhyz4/unZ5DaXMyeqeN9d7dnlDftT6mfeEEJUWAjaR9ZxozEVv5Lz21bF99LjFYe3iO8sWd
	qgu9zKKlLni/jaH35jjQTOTsGMZlPhqO8LxR8vaLUAQRku1mJVeifVQXadabdpeoilq2TYntEAu
	6EgL3mpNFXeG7Q0i4WzjtMK7/aDg4K6CjkcixBF7LXR0Wo/gRkwwPIbgyuvkEgblzj9mIUSDQP7
	MQyS9O/18V0ftuMGD7wqeUuDNpugtx13BpCF1uZWfLsJH/U00ZFn3uQm8CJHieBO8xHp6ltzL6a
	YJreVKFinxko03tfYeYUIdvSMLqPYjCMaWO3wP5WZllHGS1CBTpjoQvWX6X4hkV+78i9136F4Ne
	Z8LGJbXwx9E+dVJi153XSQlwiPTHhM8GFmmyZTW/W
X-Received: by 2002:a05:7300:80c5:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-389e35f4883mr669960eec.10.1796945748933;
        Thu, 10 Dec 2026 15:35:48 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e471c692sm955180eec.28.2026.12.10.15.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:35:48 -0800 (PST)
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
Subject: [PATCH 0/2] proc: restrict access to /proc/<pid>/timers
Date: Thu, 10 Dec 2026 23:35:36 +0000
Message-ID: <20261210233538.29552-1-dennylin0707@gmail.com>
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

/proc/<pid>/timers prints the sigev_value of each timer as a raw
pointer, and everybody can read it.

Patch 1 makes the file readable by the owner of the task only.

Patch 2 makes a file that was opened before a set-user-ID execve() stop
working, the same way commit 77b9b342af64 ("proc: stop the ksm files at
a privileged execve()") does it for the ksm files.

Hungyu Lin (2):
  proc: restrict access to /proc/<pid>/timers
  proc: stop the timers file at a privileged execve()

 fs/proc/base.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.43.0

