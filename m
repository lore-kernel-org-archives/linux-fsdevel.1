Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227894;
	b=j9EqfupPTpBJcSAEhF6LwLIU01i+ejRVqdEJTpJaXu1NTDECUzAhK+OTS7e53GRO3uat
	 W6SsyyYo4zPMY9VvWazv9f9nandPFd1HXdS1HwHz1zLjFbO9uv8mS/WMvwH7PwMv6DWYq
	 9BYaJAipCF7fyGd507Ps1umw/0qxRXXyG5EjgsnO9xDlzYH8b+zsb7VzvwKTUIer+fuTb
	 6I6U5N0+4iUm7MC4Y/xWmXP7qOik+LdQkaiokZ1fKFeS1UzPtnyMXa1rkQudZoqWmdpth
	 L+WQH1p2IQrJATB+0ym2y42As9cOIF6CNXWg7Y3PezMbOAiKLUIbLF7urrcM4ZoVdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227894;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Gn5Tx60FSnePZdcjBKfGuhU2LMZsg7B3ACDDQF//5cE=;
	b=AZ7Og/vXx3cN9JLnCDFJHo28gEL4zikflgKG8sIq1rOwVBW2eBTDNLHqMvzAMsQZe8tn
	 aHxvo6vJbH6PpA/tIJEcxOfAGstNXidgUJuLVa7VhIdBBSQZlHbkLT8bUJHYvSfT20hoz
	 l9PYg70NRP17wi/bGMShITuG7M3pWQysmS01BerXtSJt4WoUATp15TE5Y+UwWVLhcBiGt
	 9EvfI1aWvLDmx86SmFmT+1pHBxLFmZSv+tuGGQRv6Be+U6uJ1XT4+7DnUPtZLTW2V19Hu
	 aMv9ouz5ZmELBTAdLufZEP8Fz1iYEasKlxIDTqBIXEM+dRvV5otA+sQAblNcbi2KSZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aVIRJOvy;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C13A606A31D;
	Mon, 14 Dec 2026 05:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C13A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aVIRJOvy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Gn
	5Tx60FSnePZdcjBKfGuhU2LMZsg7B3ACDDQF//5cE=; b=aVIRJOvyuPELhJnfTX
	aDDSpX8K3qo0oAlTCRjWfM+BMOt4H+AoIn7kghh+aeFmy6I78u63rD9yqaHopjc1
	WUqbIoSfnZbnwqSmxmjb8nYVVQw65Ok/m+PgfqYpWb9UthcVRnBGr6yqF/IvPHRy
	fPZwkTtvwrj3X6yLHVB7ybeMs=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wB376JhhR9ro685OQ--.24678S2;
	Mon, 14 Dec 2026 13:57:54 +0800 (CST)
From: shaos <shawnq1@163.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Shuah Khan <shuah@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v2 0/2] xattr: account for existing values on replacement
Date: Mon, 14 Dec 2026 05:57:51 +0000
Message-Id: <20261214055753.835121-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wB376JhhR9ro685OQ--.24678S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw4DuFyUZFW5Kr47Cw1rJFb_yoW3XFg_Wr
	ykJryDKw4rAa45Wa1qkF4UtrWfX3yfG347A395tr47Ca4rGFWDuFs8trnruF1rJryIqas8
	G3ZYva1a9r13ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU07DG5UUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gIcKmsfhWJnDwAA39

From: Shawn Shao <shawnq1@163.com>

This series splits the simple_xattr_set_limited() change and its sockfs
regression tests into separate patches, as requested.

The code patch accounts for the resulting xattr count and aggregate value
size when replacing an existing value. The second patch covers replacements
at both limits and keeps checks that genuinely new over-limit attributes are
rejected.

This remains an RFC because the intended meaning of the limits should be
confirmed: the current implementation reserves the full new value before
looking up the old one, while this change accounts the resulting stored
values.

Reproduction material: https://gist.github.com/shaos26/4ba329195592088b956746e37fd15c8a

Shawn Shao

