Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828030;
	b=BvdlrkX0Wa6C6VEHNxEgUtNPSWFJArtqaV2G5LbRv0FlppM+FJgGdpJI/0FYO7900ZVE
	 WurPtJkQ03Hr3xOhwC+jMFnXml2ZgabGT2ZZl0MNhpE0iF4GMJ3GLXwP4bYQ3+8fObpgz
	 eXM9JVJTOrp1NbKUtEqbGgyn6PkGajAfrz3dcG8goRvgi6665decINB8jnikG/HsvYHiv
	 Ksxf9D0PbfFRNXgw939CLYDF9aNBl4FVjSzHlHPIy4iwzBR87EKuJVq+UthGQZFXeBKaZ
	 YFgUUlVHHZVUwCwxSGKT9woHBsN1oEG00+21BeOKa6XdAucFr3BnSOHW16l/ZvsbmSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
	b=0T8huuPLUxxDjR0/vrqpM2YRtcnVsuTzpUY0Y7uiRERanja8VYDoKEcNHCjqrLXMfpay
	 irMD3Nqylzo5LJ+VL4Ilw5Lb/nGbYl3Uq5dNMJ/bdkDHo3jGcLwNTaaIAsgyNAZEccP7H
	 oARS2qed74S4/CtmZQx4lxGQ3cUi6bnTz7dq2GmEFipAHCut6f/s56ReL3JW1bNvJFo03
	 0CoFAhhvUu6PVBbl2D8yOnqQKHciiCzY9R8hJ5P7Qqf28a8aeQfpTgcCONiG2aA2F66MR
	 4mfIZogeSsEiA7RDKS7UhUvWsmKXmkLeDvJMH4CCgUUJbjjLHm+j8kBCcr6q3WOLbQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UlebZgrg;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2BC60A3832
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD2BC60A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UlebZgrg
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1191953a12.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796828028; x=1797432828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
        b=UlebZgrgwlxGUj9rOKqzcxT9dMyeQ05SXI40i+tOWyETCicNgHY9AeTlvfPml/QKRR
         HUKYUEo/3+r3/kgW46j+QQAXp0bpui3ifgdQDMyyTC6P8ElJ2osMS2z0tNNCUvLnpX1k
         6B81WCVJJ3FaBA593ecI29dOHrjAhVtq4cq3TcWs122Rps2MFtrFun12okyP4Bd7ZhJu
         K4vCxG1i6CKFS6eupCx95MfhZ/UzdlMd5qInS2Ic8N+bGHhcQ7pTymv775wCqlNVUdwz
         fSg96zYHDZainTylNlRa2+vPZmJZWgTGO4cd3ouwOYHSMjg2VVmL4NP0BfpJ6bjc/4PU
         CUGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828028; x=1797432828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
        b=IsSTJuycoENs3oVxO/YZH0qVG/+eL3mMLaVlP9r3UoZsA7yjU/EsNNZfE+Xl8JVgfp
         hcNYQUFxmzBLUeoAweq8SFlJnKquDh8TYwqb3EzjhB0sAawq9jLB0BZJMAekWX3/WdLU
         4TEVzTC8VmPghQ1dt2dQzNwPcziV45y+vTIM4t2UFoRg7iVqZgiElYFNWB9QjiZtEPn2
         yMPwiAIoC9URvhaz7M+JJ+XvVebdHasyKzKKtxXrvqkdDwfrvG+OVQkJzVsSpQo0tHKI
         LL6DM35fz9hLPiEgD49D0x37vGnLmiGLJa03LXQJvRyZfPeEEwZLd42ODqXY5QF0gRXB
         Tf4w==
X-Forwarded-Encrypted: i=1; AL+hErEVkunM/Lh7ebBH+BW5O1wfDEFvEnnbE6UGr+7geslGjNiATC9d1kL1UmcOHMNMo4R4lJ/6M30qEjAOO4Fm@vger.kernel.org
X-Gm-Message-State: AB4q+uGCQFQKMrZ7NL5PNLLju3JvGHR96zAIwX6MoqZ6vbLZbH8MbEzM
	pR0T3g6Z/AUIaVZ1M6jvo+qHquRjVhXsSLs1UM5TuBVja3joBYi3nTYoCaPqdFmCZDOt
X-Gm-Gg: AZFdTZdv8p8/KhS7AenWK3cJWtTFAaN0uHVaNoIQRQRhC1HVC0lQV0qFODWhK5dEm1A
	At8qmDpX9ixTcrpUP854uMCoNeOmZptkgjtdu4Q142SC1rKcIjmKoIIjWUSz2dmfuuXx9tsxPwz
	Y9oFQYZY8Yb96WS9tQ6N/TJ7CKa0DJ6s5o+Lhs/893YuovlOaE0rHn46nop3tPvPv7w9MOlBYp+
	FHUh5l4EhVqaPBVjxqy1zF9F8BPFf0jc/vD0ugDxOQUYbFFYTPmD2aM8IwDCOiikwu9Y90zAGwW
	aENOxWEVISjxJKSjnpmO9ZmA1wY5IdELEOvIaED/DgoWDyX3khgqiwRkWN3VKBQKjd/QgRYcwTf
	RZIyYo1ruHozKEAG6MAwbSI4Y5gTyc+iG7KcPugr4KSb2VPfGQLaL3j8JOB+1i2CgPgTsOvkPHX
	OZ1zo7f4fqXo3SGpwgC/VL1G7siajip7pkLHmdz1A+LywFlUVES35JeF8UQMCNkWwTUSYcE6UHH
	q+ePuAKLFc2/8MRr1Oh+67Ad0m/Yy5Ak1UocXkHj7WgWHu5uuyq8IqXqrK0XxpmJTng1gxt0c61
	yKz0Z5jtGcMwweD/sTsJWSHyXl8oJQDLmTOj/7CgS1nhwK0zr97jEdOyqjKW2G7ul3c5zOojbfT
	t/vMrTBM/v6GK1DcJT9uf5e0d
X-Received: by 2002:a05:6402:2747:b0:6bc:5f9e:cf0c with SMTP id 4fb4d7f45d1cf-6be65dfb3e5mr1783733a12.11.1796828028141;
        Wed, 09 Dec 2026 06:53:48 -0800 (PST)
Received: from alex-t14g7.localdomain (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm780299a12.1.2026.12.09.06.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:47 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: brauner@kernel.org
Cc: josef@toxicpanda.com,
	stgraber@stgraber.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Seth Forshee <sforshee@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Shuah Khan <shuah@kernel.org>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	Serge Hallyn <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 2/3] fs: refuse IDs unmapped in the filesystem's user namespace on setattr
Date: Wed,  9 Dec 2026 15:52:02 +0100
Message-ID: <20261209145227.114323-3-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209145227.114323-1-alex@amutable.com>
References: <20261209145227.114323-1-alex@amutable.com>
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

Since b27c82e12965, chown on a mount without an idmapping no longer
checks that the new ids are mapped in the filesystem's user namespace.
Check it again, as fsuidgid_has_mapping() does on creation.

Fixes: b27c82e12965 ("attr: port attribute changes to new types")
Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 include/linux/mnt_idmapping.h | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index 78eeef4c2996..3c9a8bb2943f 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -152,7 +152,13 @@ static inline bool vfsuid_has_fsmapping(const struct mnt_idmap *idmap,
 					struct user_namespace *fs_userns,
 					vfsuid_t vfsuid)
 {
-	return uid_valid(from_vfsuid(idmap, fs_userns, vfsuid));
+	kuid_t kuid = from_vfsuid(idmap, fs_userns, vfsuid);
+
+	/*
+	 * Without an idmapping, from_vfsuid() does not look at @fs_userns.
+	 * See also fsuidgid_has_mapping().
+	 */
+	return uid_valid(kuid) && kuid_has_mapping(fs_userns, kuid);
 }
 
 static inline bool vfsuid_has_mapping(struct user_namespace *userns,
@@ -190,7 +196,13 @@ static inline bool vfsgid_has_fsmapping(const struct mnt_idmap *idmap,
 					struct user_namespace *fs_userns,
 					vfsgid_t vfsgid)
 {
-	return gid_valid(from_vfsgid(idmap, fs_userns, vfsgid));
+	kgid_t kgid = from_vfsgid(idmap, fs_userns, vfsgid);
+
+	/*
+	 * Without an idmapping, from_vfsgid() does not look at @fs_userns.
+	 * See also fsuidgid_has_mapping().
+	 */
+	return gid_valid(kgid) && kgid_has_mapping(fs_userns, kgid);
 }
 
 static inline bool vfsgid_has_mapping(struct user_namespace *userns,
-- 
2.47.3

