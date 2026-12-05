Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469539;
	b=VF7AQOgdIt7GV/+KZoCAb22GbEo2wzO0zzNmk8rgYCpuVZBnNLWer6yAzLXILZpuUJqa
	 M8KfJxLi8z3Tu9RHidIiWeVyFskxLwD7qUzTBvJCBIV0kAJiLxUWS8zRYgxnE1vx+R6uy
	 rFKlFTcXY6cg4Af6Q1kKF/feFi1+YGNF3dPGnAeFgE+jCF5vZ95oPDDQbbRQRlEOMZyTJ
	 bqoB3qnKEY09qYAPXGuCw/edKBqSVQWjbuDuH/HmnketG+YpCUx2tb81Nr+NWe3kM8hoc
	 vG0hAJfLEYsZcRWtkvASHsYzogBRJ43teD9n+76d2ht1vbsaW5Uxp9C/36NOi76U9og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
	b=Yatl0dIKhZWl2Ih3SK/ETk9+Nqa5KTnQlMu2tWD+lVkTSCNV2O1taTaV6orDDR+NpUDI
	 QjcpLNVn/A5nFrvzb/bBpW4JE8jxjmxvhpzwMrG70g0ZktDCIf0lMctQldvNOrEBdUW+8
	 OAAOjbEHDRuO/+mkHSbP/hY4jIL7DaMM2WrPCBUJsBUW2FBX8WmV4Rk+GoJu2Jx8MGRBL
	 sw9cNA5OtFAexOG/OjhRWqjgBj2X0zW+GR16GSW6TatZ00BOqV/UkdHUum6MH3af7q1/t
	 f0FOmGVJF+FcwQj+ZuKXxVCVBSSdYPKmLy4YcwZ7zMiUPMpmkGedrN//JHrmwE1qckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0eamozQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93822606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 11:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93822606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0eamozQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4024385eec.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 03:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469538; x=1797074338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
        b=M0eamozQXtRslmZJEo92RpYW835h6EYcvfMJye2bmDb0VS1pJ8Ho+Bghb71WHtrQbs
         fHYImsnxKkDFPS4xPN2dJ4lQKyYVQH3e7vbgBJ4kDmCfcRJN9FthAeUpCC8vdOmVc1iC
         JkvrZ8EDB+VS57FNujFYpuvx5X4utPTDFYEV/S/NatMBF+4LES+W8m99l6Hly/A5325e
         D4+7/I5iaGK2ADFkCzwP3ugJpwX0SlhMna+Jzz4NqxfMxl75Gw2tQKGwjGY7sbExCB0x
         GZUJW/54GLqB3lWrHhU4RYZ5lzSfdvhCyLEe5WiQHZdEbUue9MaK3Tkeb5n0WEStJU5l
         fSgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469538; x=1797074338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
        b=ZfYFLtFmURwKx4dMKc9qGICzRAbSnQf5LxrHShBp2dwHstVy7h3Sp3FJIqXxv7kIo7
         dgIt3o+eJnjXPqQaudJmCxM2VgVj/HwjCILlKFDeX1csyrzheZYB5hSQAwyTfT+ImVdk
         i8UNRF+jgeMrfShaVVk2Xv5IbLKhMig86eEUX+7L1sKj+jO2vJ4JezPN0h8Ilnjzbaxe
         fWGNENa9zPpGW5UoqLzXrrZpirB5nDgfGEZ+qaL0zy3BbgG27GZezDa6AlWVuzUBL6vV
         Gxnq3GFCsZNy9PsMRgat+nEy0oMfbsUr0kujkt74JQI9IjWG8Pb6IE2Cr2+LtTLcK6hF
         j8kQ==
X-Forwarded-Encrypted: i=1; AL+hErEzcqt2U0XMru4otkiGCthN+3tOK+kk+jqMbbleLJczIXmQaWoKVBX91eArmAglb44+m/oGT0lx8IiIzYBS@vger.kernel.org
X-Gm-Message-State: AB4q+uEm3Mo9H3ETBOd6YhfO4nO67jE4wkhlcnf1eAb3u874kas2M8dI
	+E5XaMvDKajnHw+T0tWy6PlKSI8dZX7J6xWvuL8J7fDOABBg+Nq/XM4m
X-Gm-Gg: AZFdTZfX+Y4EnKg2wyhopVIB/WbdAdKhJ/hXJqnk6UD8gPYYILvObJJIPiU+kNJOzSc
	3Tir9fAppNwqHB91dXcFjVInCz1lEZ7gCn6LAdmcL0oFOIKYHq1ZpHXul9pEtPnmdsQI0hIPuZ1
	hHtyTaLPGsqpd82hmZe/e1O6KUxYzS3ORi+G68jd1tMWd/8lGJgemxA8zCfGaUxcZFDDf5hrlRa
	Utvp8gPOFosM2RmtbqY9chYFoOqt2wYPLkCMLUhxUxPLI/EgYeMS4Xeoh+2zBujvNV+tcQyztTi
	kpi3muaCa+aqrRC7GH1RbcFClt49KoI7IQtfaopQquPZTalGNKMf3dhopOcTW3Y13ziXlfT4fbL
	SOmOe0Np+VegGIBxT4LDy4YPGHMMeHfBoUQOWVUVR5f6woCrZfvJnZ66ewh9lnbB72TJGO23DBa
	afXB0KGQ961HLYDF5Ajnr/QlYI0q0ZfghTJSCNeBnri2We3SaffHGWVoXwI8roX2/QsO/A3M5sj
	lS8qGx78EJv3cRqDqTpMNu7vd3WBLouZI36wfp4BQQ1ajK8qAX+DUhRtDnQ+b/ZO7dmqmQmnNAq
	a5+27pkkYJx1DLOU1BuH1MA2I7w52ORidDGoqu8/tKv61yNua+6+GOWR31R6
X-Received: by 2002:a05:7301:18a3:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38751fc8c73mr5322143eec.1.1796469538499;
        Sat, 05 Dec 2026 03:18:58 -0800 (PST)
Received: from bridge.. ([2804:14d:ba6b:8339:2f1e:1a08:a5a5:e2a8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm18148267eec.20.2026.12.05.03.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:18:58 -0800 (PST)
From: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
To: brauner@kernel.org,
	almaz.alexandrovich@paragon-software.com
Cc: 847807867@qq.com,
	ernest.borowski.git@proton.me,
	yun.zhou@windriver.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
Subject: Re: [PATCH v3] fs/ntfs3: fix double ni_unlock() in ntfs_readdir()
Date: Sat,  5 Dec 2026 08:18:33 -0300
Message-ID: <20261205111833.54526-1-christian.aurichzm@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
References: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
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

Shuai Liu wrote:
> v1 [1] and v2 [2] of this patch received no maintainer response while
> the bug kept crashing; re-sending unchanged as v3 on behalf of the
> original author, with the syzbot report tags added.

Thanks Shuai for resending, and Ernest for testing.

Christian, there's been no word from Konstantin on any version since
October, and this is a 7.4 regression that syzbot keeps hitting. Could
you take it through vfs.fixes?
