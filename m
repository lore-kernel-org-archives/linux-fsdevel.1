Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486230;
	b=UOcX7OW4VXYP0Zn1+qwI5P4YGXgCB/lNoCtM6OACLar5oTgW+JnCwuKwoI3IylwMU51F
	 m0cfjE7wNugXeSC9qroS9HdbAjcnL1q9rsPZZ1xUElRtcbWc0Kmjh7Vq1sEgHINQDT1c+
	 M5dSojAuxNTSv0Zl3FHT/n5yILRioATtg/vwuFodsk8L25R1ai3JPKNOUNqv7umMzQh13
	 Ia0DFzdCwfAVc47+jI9naGxbAFr0lav21wbIwA6GFuJsHxdHWptcrXiaLKU9sDv//i0bA
	 o7RPzOM8rKVoMkv3gtZkdnab/4J+9dRcbt1NZ1d9Hzr6CKd6+qeMxb+5/PHsomsj/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486230;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ZhT87ENFCvbdulG/4avUVL32IKxgUKhiJgqu1oQ2ZDc=;
	b=MK4DmQt5ySVNHkxuQtQJ51yGbXNIagKNrme+lFThp1ai0TxYyyyE56l7jyogosmbObsA
	 ZvRuTZPrwWIXZTsLfa34IWz/NCIT+a05zb06ka1x30yFB9DUcY8WfoGjd/czHpQ31lSzU
	 D5Lk394iDZtU7b4900lRAz3ehKSTnp+iG+NWHReo9J16KC8V+Y2cc3h9DXhOtcH+/PfU2
	 3fIgWuktLnKxY3qlAsJ44vg6XNhf4VKEFap5aZchEEAc6vdWIGIUNlZltyUwsgOaOAgZ1
	 29llBAPpphFCyddBD2hckMWrZu4jiY+EQSjEcfwTSdv65oq8087GduNWeBy66ezYtpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkTFYVTC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE355606A31F;
	Mon, 28 Dec 2026 19:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkTFYVTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C3A1F000D9;
	Mon, 28 Dec 2026 19:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486230;
	bh=ZhT87ENFCvbdulG/4avUVL32IKxgUKhiJgqu1oQ2ZDc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=bkTFYVTC9XzvvppSceJXsHqScFwx0eIjlWxST4M4EIQwo0cPKs4Du/30Ng19Pn3bB
	 9Z28eCVRxsEZWIABs7b0aJAM5UM5poEsIxmnCBNvWodG7FdWmYvwQi9NE+NHEvTs7j
	 Wy9L1BoBch6B8pIGkwq+VxK3sqiQixfrKMEpyCW5sk4+mqcDDALagiSk14VSYwDPtC
	 szKNEMfFqkqDicfl/k70sXGfYCNsC+SeNQm7eOA9/piyuR5ayOJ9Lqjt+CFbx4Auyd
	 tcmGn1MHiK8OzJxV+CTJOM1kFnB2ZYQPXmRM//wI4xItRWwNrMWgb5nZ+d8sV3XD4T
	 Vm5Ne3GeHUHEQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D53F3931060;
	Mon, 28 Dec 2026 19:30:30 +0000 (UTC)
Subject: Re: [GIT PULL] ntfs3 changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261228110629.11144-1-almaz.alexandrovich@paragon-software.com>
References: <20261228110629.11144-1-almaz.alexandrovich@paragon-software.com>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261228110629.11144-1-almaz.alexandrovich@paragon-software.com>
X-PR-Tracked-Remote: https://github.com/Paragon-Software-Group/linux-ntfs3.git tags/ntfs3_for_7.5
X-PR-Tracked-Commit-Id: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2e492187fbb8dc24587f824715dd68312431a399
Message-Id: <179848622903.1943044.17364094977005558660.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:30:29 +0000
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: torvalds@linux-foundation.org, ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Aljo Joby <aljojobypls@gmail.com>, Alon Shakevsky <shakevsky@berkeley.edu>, Andrey Misiurov <amisiurov@cloudlinux.com>, Andrey Misiurov <andrey.misyrov@gmail.com>, Baolin Liu <liubaolin@kylinos.cn>, Cen Zhang <blbllhy@gmail.com>, Cen Zhang <cenzhang@linux.microsoft.com>, Edward Adam Davis <eadavis@sina.com>, Hongling Zeng <zenghongling@kylinos.cn>, Hungyu Lin <dennylin0707@gmail.com>, =?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>, Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, koraynilay <koray.fra@gmail.com>, Leonardo Pellizzari <kernel@leonardo-pellizzari.at>, Mar Dominguez <mar@talkjune.com>, Piyus Kedia <piyus@iiitd.ac.in>, Stanley Shen <stanleyshen1886@gmail.com>, sungbyeongchan <tjdqudcks0424@naver.com>, Tabriz Hasanli <cybersec467@gmail.com>, Xue Boyang <fuchen.dust@gmail.com>, Yunpeng Tian <shionthanatos@gmail.com>, Zhan 
 Xusheng <zhanxusheng1024@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Zhenyan Wang <maximwang110@gmail.com>, Zijie Zhao <zzjas98@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 28 Dec 2026 12:06:29 +0100:

> https://github.com/Paragon-Software-Group/linux-ntfs3.git tags/ntfs3_for_7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2e492187fbb8dc24587f824715dd68312431a399

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
