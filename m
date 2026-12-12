Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084379;
	b=i17yJdnTFVVyXymmK1cDAwXuOP0Zkdd0xOPMFmqN8V+MNEUKDf3dviLx9bfrvVzfxwee
	 H2dvpE61QHjtooMjE9UKeRzmWI6+QCg5Yy7H4rSQa9C9qnp2fvAkqo2YhobsmvZ8/fH23
	 s5TIl8CLDn7S9MR+v7dnw4a7U6tXf4yKadeMRPimbfwewCQgzP+3ItzJ3Fzva7j9FNheA
	 ygWVQv5AlJ5ISiQ3WaUTeBzBYwqknhEPQyOlvmh7owJ2ZHWze5z1l8H/4La3l71odqAcf
	 a780KH9bnvKU+rErmZZXeEuIY1mNVtp5C6lve/DyZBS8UMx0YYLUqyWBp0lGGfijdjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uuW7j/KfTAl8mXF2afqzTtvqIGcGmtCPb7KIJWwOM/Q=;
	b=VV8ybB9h2NKOy0sjkO9lURpQNiGNm3Ie22DS3WFSkXCI7CZXcajYRNemyCyzvOsyoicO
	 A3Kgbo3QhbmqXMU/jjRtbZYLZnUFJHzip9DL1ki0J103WDWT5ddwNdxNXnESi95gDgnk3
	 on+VW9aMXa9QiKAYFFjPkbaJJlvX7RXB7+HaaI5VlIJS+5lHjkbhCF/5O1YouBmxZKx5o
	 ug775GBSEqstvArdpNT+qslF73RWKptvlqiwkIVSTMSFviigvIhxAenxIciz7TLwJT3W9
	 lbxKEupM66PSjvvMk/tW07miAx/BD5Tmk5NCRPLqGiE/3ko2iaxrI38GZb4+06rjOJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkJS09Ud;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4D3606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 14:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkJS09Ud
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso14842705e9.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 06:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797084377; x=1797689177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuW7j/KfTAl8mXF2afqzTtvqIGcGmtCPb7KIJWwOM/Q=;
        b=IkJS09UdHnSTh08F2fK5BSBtQ/YV6ZiJDCPgFAbc8mKETedkd3NE7HeT/Ar+D2mQch
         b6oNMcu4DGA1C8JVaC707AdAy1zHUhnWqeGVXPj6H0K19P/QYlmTBOdLwgiqnk5Ja+XQ
         EgdwK/zuJJrpUgzGXi+YgUmvOal0LT5J/TFQy5jdrDGCWp53HTnCqFglOuVww+qUW+fP
         CRVEv26BGLEN7dAF1vh9Fr7Kb3Qcchf3GXbGR1cq8wfSP1I6BvcB4ENkjHZp/5p2GJI2
         9dFXbvvJ06Z4Mw5CMtC3Ti1gINUeQ77wHuQqsiE5EtkvKupwWbVFlhyI2qrJK+flWINT
         h1og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084377; x=1797689177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uuW7j/KfTAl8mXF2afqzTtvqIGcGmtCPb7KIJWwOM/Q=;
        b=b1MGiDX+PVc2Y8xr0PQVlpNrS7yKucTkuYaVqD/kiPD2vZPrYyouGRS85fr4OXGlan
         LOIP1Hcuqh0FjiY5IRY1yq6dkrd07wMAZ3qdViapvbRzaPbPBMB1dqsIkH2zKUKZOzZA
         vNcJkEwL7DLBK8P+2cU4QvceOssTl6wUqBQo69XFV4+jejbA8ZMc3IPzjZHvSH4IEuOc
         8yrCMG19Zq8AfWywc11bbqHmhvgZqBXT501H2odmFJG1BkKbAYrRN8k8GUjPV8UiGOop
         bPA+IKzYsGP+nH0wMdzksjbTDrZvwGtrODDG0bvI+j1YEowRClEWfwKAE2xv5hywgbnD
         zfRg==
X-Forwarded-Encrypted: i=1; AL+hErGKJ6GsW0mYUPgg3YfN4svygMieLcAD7j2wYx8upLzuefrHuV0B4L+RStSDoNRqHIlHc8bnCr6m/dk7wNuX@vger.kernel.org
X-Gm-Message-State: APuU4Z+xh0D/BfbyZtHbiLKUyUSIKVJmiw6Zy5PxKLznY+kRRw5dGnd0
	/v365XLwe+btLBFFchS/eW1BNYJhZaib+XqxMVmyFhRivaF5erxirP/J
X-Gm-Gg: AZFdTZdmaFyFkcdhgZQ1owpjkC9pLNIxt3SQtqVf3ptHt5bbvpWGy6iDrSs1RzDaTXa
	5GTUFnhoKtcGDr/I8u876DSR7yYMh9JYC6gKBFQaEmNo/8mvNd5QssofPL1nMOldvKXh/tymuwy
	18lRppuf05YOk/qFM5DLefsbKO2EqxC1IyiT4mVqG4aNRPRNQ9JQEB4u+wi+dv2U3P/Y0W5qK0X
	DYDArpRdjErbayzw/Yu5+Ps1ir9xrnNSfrSHWVOrYZUdocUhT66C5pTXsOM9pmcEHt0znbFiVib
	YeE8fi2x7s1UQYay7DZph04SGFw9PoHj6qRZsWyRVz9YrlTGfykrjt1eutsbRnaHT3qoNpXWcjn
	a9QisgIaWjNunS0Q3lRTkhWXxIxbFYxxhQEo4wg2jFHf2Xk1n8lGd9k1MJ0FU2kSyXrIeBInK3k
	priCwHYwU7uOryu3V8evQRbWIsBK/3eG4WiFY8ySpWBO8c6fWxOXODcGfpjUF+ck47A6ksQYOQK
	219EXihvCeyV//eOhwNFIglHBpd5qa7ucxv7Eg+UnwXFAdAJTsvNjcNhCMXlcEsMrnKVbUrdP1B
	T3Gc/SiaHOqJpo02JK/cIXSz+Yz2nDbjLTm6TluyCS3k75OgHigzaN81pAcepr58/TUDLNCqUSs
	gTvTDld8CKp+kAlewiY8lBZHgMTXNltgtiTyai5I=
X-Received: by 2002:a05:600d:110:b0:4bc:39f8:eaf4 with SMTP id 5b1f17b1804b1-4bc39f8ec8fmr970045e9.4.1797084376609;
        Sat, 12 Dec 2026 06:06:16 -0800 (PST)
Received: from f.. (cst-prg-94-174.cust.vodafone.cz. [46.135.94.174])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm107498575e9.0.2026.12.12.06.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:06:15 -0800 (PST)
From: Mateusz Guzik <mjguzik@gmail.com>
To: brauner@kernel.org
Cc: viro@zeniv.linux.org.uk,
	jack@suse.cz,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Mateusz Guzik <mjguzik@gmail.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v2] fs: fix a sparse warning in fs/filesystems.c
Date: Sat, 12 Dec 2026 15:06:11 +0100
Message-ID: <20261212140611.881932-1-mjguzik@gmail.com>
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

Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/filesystems")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-lkp@intel.com/
Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
---

- drop the null cast, updated sparse no longer warns on it

 fs/filesystems.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/filesystems.c b/fs/filesystems.c
index a09f4fd95ac0..b15bf7c833ab 100644
--- a/fs/filesystems.c
+++ b/fs/filesystems.c
@@ -283,7 +283,8 @@ static __cold noinline int regen_filesystems_string(void)
 	new->string[newlen] = '\0';
 
 	spin_lock(&file_systems_lock);
-	old = file_systems_string;
+	old = rcu_dereference_protected(file_systems_string,
+					lockdep_is_held(&file_systems_lock));
 
 	/*
 	 * Did someone beat us to it?
-- 
2.53.0

