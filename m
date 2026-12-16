Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439632;
	b=DLdWOi8tQNN4XkLzDrTVppjMGXmMM7KAy+yDvqrAJguG9xCvAQO8HuHy5ljivcN1HQkz
	 jtIEM+OvfhMicGzeiXwXd9C9v73uYeuf5hgAZIq7jqr1hUC9uQzKq3fi4YHKHXDnatDfa
	 ApiOC2vFLhHbDHfkZzvYDYmqdev8LscxHt1w6ybcyOxXYNN6/jrF5pivUPB5WB651Zgt8
	 SHkkyfyCDSV7efdjoQfLRuYxh8qacJZbxo6peCjmX9U5enNcUZjZjlQP5neUwxBOQ8wmK
	 Yt0HddhpY5tg5+B20HHR93sHZbcpX3YywxRtkUKNL4crWXftwQ5wU6Y8jIs/KOqkgRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439632;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Envelope-From;
	bh=1cP22YjEBlBNzO/FOqDJ2fKQ/SFwb1lglEy5DOl/INk=;
	b=UnLifU+Qepp5Nyn52c+lOnUTd3aWtQ/pFjjIvkb1/uXPHJMEFZxAuJg0ArflmF1jutdZ
	 vQ87xOiK8iOsQnrXhskHtDOLJoh/TkMo/pm2zPWAVILuRINkwcc92uqHsmmFeVXxho/Kf
	 HcOF6YKYiAqYjZiHmTmsExcRCCfiqeH8JLta+OICd3Z7l7GBhVcKDEl76FIWt6TEIGGdV
	 Au8J1zgTx/IQA5UuEgOQSQqfEoN0yuF8n4zO5ppsgIlg0QuQ0ysR6/Na460jU0lhxe9uO
	 jDpndzR9/tQPCMXo68dPBP1tPhRsmidfc8z0P96gga1UznJa8AY2cGZol6D/yhWu0Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=leBCEWZ8;
	arc=none smtp.remote-ip=198.54.127.156
Received: from out-2z4y-a156.jellyfish.systems (out-2z4y-a156.jellyfish.systems [198.54.127.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8E6606A326
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 16:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8E6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=leBCEWZ8
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jqKZ8658dz8sWP;
	Wed, 16 Dec 2026 16:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797439607;
	bh=1cP22YjEBlBNzO/FOqDJ2fKQ/SFwb1lglEy5DOl/INk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=leBCEWZ8uL8VbEWKvs+xj1GPvJfw+SeGwpW/NcCllw3p52q5NzfvibTJepyxGfmXm
	 XJLQgNDOWnw3nhR9B1gSO5AthEhadtSJBOrfsjTpWi4fz8573zh1iFeiJJMM5eZeZ9
	 P13L5yu3ynpS8LzS6enyhP8sTwd0NANYR34VmAYWzZpX0x373/+5rEM8fjDUPCUiUd
	 RqyFR5oWp37f+c2QiBPIe1nX7QYx0tGGmAhiCGdtzbkvQc1uWrmqdcCioTUledE4Ds
	 HLgUVtysz1RkKhflVfdYy3zEMasPYQPa2+2H7/ArNgyp+/Jw5/JeXscf6RPCJmrDk/
	 +Y/PmMiWnqMfA==
From: Tianyi Chen <hi@tychen.cc>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: jlayton@kernel.org, cel@kernel.org, alex.aring@gmail.com,
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, tytso@mit.edu,
 adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com,
 ritesh.list@gmail.com, yi.zhang@huawei.com, neil@brown.name,
 okorniev@redhat.com, dai.ngo@oracle.com, tom@talpey.com, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, mjguzik@gmail.com,
 zhaogongyi@bytedance.com, hi@tychen.cc, linux-fsdevel@vger.kernel.org,
 linux-nfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 00/10] filelock: share nfsd's delegation recall filter
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
Date: Thu, 17 Dec 2026 01:46:38 +0900
Message-ID: <179743959834.866857.15290702958999756392@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc

Hi Hungyu,

The btrfs snapshot test passes both ways now. :)
With patch 10, I no longer see false positives across superblocks.

For the local F_SETDELEG path:

Tested-by: Tianyi Chen <hi@tychen.cc>

Thanks!
Tianyi
