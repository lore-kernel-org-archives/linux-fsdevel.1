Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193714;
	b=k2yeJGCLMJkMwj13AXqI7t3w4fZW1+kUSWEuCl3wXclyUmRJNwx9J3pUDj5PDsKWCp9U
	 LmaMNTE233bM5accb6cYpDE+Wn9KG4BwYfK0Ap5H7Qm61hw1wcY3U7+eTCD3ixamtnIVB
	 gZsNtdoxrYIvawnYQ5XbXQPpmhSzm2uCPmB88MZQxp0o6mtXPwyfg017Els7rE7rgEAy2
	 kdkE2HKJvAeGWKMWE3oKKW0OJwv3FWBQ721Pqdih0S2Bkvc90wfoNPMnTk0WiZ8YwCcKx
	 VYJxcV+yiaGBqerxataXkg32cjGSE1HdGYGVliII0XDraa2vu0qJgDQ22+hVkeIpcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193714;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MGKMuzPxylz9xEhTsQTbHmry2m1RoxWGkbh+pt0N8EM=;
	b=orLoaxWRsstaHQ0L16ruWsl1QqQFaTAoC/PhWmpq8PmR4II6IYVjX2OmDb2oq2e2zC0L
	 CJVoyHG2ESwFYX1IKFNt/Zi3YNMXu/FcYAt7yyzcqahUY985qG+lxjZMtXYhQsQYCD63u
	 XFUaOcPtN05xecKItqbUkv1Awopp3i61g5sK4ZCeQEx4br6c+qQ7FlCq5uV9wgABB7jS5
	 QRzLpNXZA8q8/a3foMvfmSNpdqSNVD9J4J4RDGCvfu4pa+dBCpsQMjaFt4LvYhlZDMU/P
	 8KeR21A2FMxp6koDLqXujKRHnYeOJLmqapltfJ+DIosY4aFaV2XLuW32uobg99heOHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="G/aWuN4a";
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86E9606A31F;
	Fri, 25 Dec 2026 10:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=G/aWuN4a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798193708; bh=MGKMuzPxylz9xEhTsQTbHmry2m1RoxWGkbh+pt0N8EM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G/aWuN4aNGT4uVADCEztXxXv1Hz8eWABFIeR1SWglFKEjOzLwascyH2Eh1Lk3Tvzm
	 gBILNvgLhNCcM++WKggL6UdqqZGsOXkHVsoaNTwRe1KfaRtu4cQvxXT5zjgkJjENgh
	 jLCq8c5sFYJzU6F8IwjNNq5dqfz+uNJJfKM8efJE=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 3C61A44A; Fri, 25 Dec 2026 18:15:06 +0800
X-QQ-mid: xmsmtpt1798193706tkswi75n9
Message-ID: <tencent_0D2C96F25E4DA0B8A862671353EE6DD22308@qq.com>
X-QQ-XMAILINFO: NibnO81X6Pb5H8F+w/tE4AZf23v1hxXy17Wcd7sYFp+r9g3mWEUeIAJbYQGP79
	 wBxolTnac7rvmq0PcJv0Whvb0l0HekynbiSghEAqMOivzrDO5KqqLRKTJ5h3qZT5AEYObJemRNp9
	 4atqFUs1DE3OYtst9kxC8SSM8V9eg5iV/sNDPZPPxI8o4HQ9MoKL3JzLICZG4BD3Sf4Q9Id4tDq3
	 8+MBEq9V/cdDOWfykasMJoekHj24+CWn2y14NX7luCRKUuk49wYBqR+oaI/IZ5nWYtb9jrki/EKE
	 duYF7SekysYodBS8dr7xg9jFQ7KBkNVu9KSENRPtgdXzPDw+V5Bqrhy9xR/vMCd4NQ8FOHWzFmBU
	 8O8rAT2NrC7t+bcvkOWstjNfDMBNg/BmdsqQQ2jISRfbFr/OJy0DsNjxyJr6LVIMIKXgskILOs9q
	 R5HWT2ffKNwHnVXN7988DcPoApShXd57rh1+d0zacdzDDaKLrYbG5lz3nnUn95OAjzJvOLup4q1T
	 r5/dUKwVHsBwYfzugwTdC6+MjfONdt38KLPU++F+v4Ps1t9N0ejzYuzYrHZjxx8aGSWit4TSZOzE
	 W03vaLQJGjai7tPmlx8MT1WmOXLSDjr5DTRS9xJgUD76PoyYfSWLXwJPgCvPzLosXpPNGbRmItsT
	 tn2mxAFLpXgxsZ/8y4Xy4vhLEqRU+ACrpZTyD+Rqety3iaC0Fyo08MInhjkw2MnHQUotx/+Gy7H8
	 aT/XhVdJAMMrEpimyVHWluygf6v1LHj295MR7loUYOt56R8g0jkE3capiLFF+VPJ2Ax1sKUoB3as
	 n8yR6IHUrvuVE0JbE74REBBPhH/sossva6Ht3KDmar3KT3pVNv/gDyJErjN50lz56teFnNC0J1sy
	 s4VgzTVURtzMEudxw7jxWz9X+JqHcq22T64P2kVFM3vj6QiHDn5Tds4Dit1YzhoPaOqKpC1TI9Mi
	 2rlmocgC/OJqonEQU1Px6VVeKNNXL08MNP1ed4UsEc3aKZh5WA2V1sJCK38Zhd7cdExFBsHczqh6
	 GsGpp/0btT7tRvyA96XN4+iGveLCglcBoQw9Ir20jCYcKXkZiLIxOY6EzzzQeBw/wg5EnvszYkDm
	 iXXahl
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Shuai Liu <847807867@qq.com>
To: slava@dubeyko.com
Cc: linux-fsdevel@vger.kernel.org,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hfsplus: do not extend the allocation file from its own writeback
Date: Fri, 25 Dec 2026 18:15:06 +0800
X-OQ-MSGID: <20261225101506.727727-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3238e82cbd08a2c2020b966419368a9b79044fd1.camel@dubeyko.com>
References: <3238e82cbd08a2c2020b966419368a9b79044fd1.camel@dubeyko.com>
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

Hi Slava,

Thanks a lot for the detailed review and for testing the patch with the
reproducer and xfstests.

You are right, and my analysis was wrong: the reproducer never reaches
hfsplus_lookup() with the crafted record, and there is no truncate().
The real path goes through hfsplus_fill_super() -> hfsplus_iget() with
the hidden directory CNID 6, and the i_size growth happens in
hfsplus_rename_cat() via dst_dir->i_size++ during link().  Also, my
hfsplus_get_block() hunk was written against the wrong base and does
not match the current for-next code.

I agree with your rework plan, and v2 is on its way:

- Based on the HFS/HFS+ for-next tree (2c73838e66db).
- Your hidden directory check in hfsplus_fill_super() and your CNID
  checks in hfsplus_lookup() for both folder and file records, as you
  suggested.
- The commit message describes the real path (hidden directory with
  CNID 6 at mount time, then link() growing i_size of the allocation
  file), no AI analysis.
- Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2").
- The hfsplus_get_block() check is dropped from this patch; I will
  decide separately whether it is worth sending as a hardening patch
  on top of for-next.

I verified it in QEMU: a stock for-next build hangs with the
reproducer (delayed_sync_fs -> hfsplus_get_block() ->
hfsplus_block_allocate() -> lock_page(), the same stack), and with v2
the mount fails with "hfsplus: invalid hidden directory CNID 6" and
the kernel runs the reproducer until timeout with no warnings and a
clean poweroff.

Thanks,
Shuai

