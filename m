Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351708;
	b=WY/JvdCrqaeMt47YznagxJ435LhRWWQ1NveqPmXBwtGEFpwH9p8tl5hjduQMnc7WjGTb
	 dEdZvoLtUjIVAisOCW3JURjHWzL+7wPEqQpsoxdOsJmsc3NHl607rDi67kh/TThatoNvE
	 6EXQQ7RswC1NZ1ZH2Hqt6shcIUZcfNLRHFhuQ+SdPWj5fMMMCrE61QjD8P2BsXVz6PzsY
	 FRFSeuwMX22hfBHP2buTB6d5tyk+BAwSN8XiJOvBwdkkhPPZQAowEQnCiZuLTGosn/dLg
	 DeoLVyVwSLPwfeOLsfmzswDpjXVT57+PydYyun01Xu1AGRX8AmETD/+ZRZzSh3pSebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351708;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Crh0+qODbkdcz2cflSfAy06ZBJcft/OrbPv/rB/dY48=;
	b=Tzhy22c/YPmBk55qU+/VmrxdJxu0vAI//BLQ+ZKam3s3HHHQagUqFZpt6wNV8YuBY75r
	 5gXEKbVd7VSzu1AHNPPoi90scnAYwRAeGIHzYCJB5mmJ4UZEt8llWpTcRFnYlhl/gM2TM
	 48GgPITFXMwBqS0x+IzMfMzq8uw1e3pIlMRVPutS3Q8TqrZ7CWpYnA8KhzKwK7xQ8L3Ao
	 JRDOAN3Qlo9/H7rK14epP///dgGfya/rQ5Qislc0PgcQ5H7tiBNjzaz2fTG/TZlVXWyLz
	 wTsSfKagHoBdQCVD6NfFtwgf302Dfpul2tyG0TH7yHW2ve9ArN9bnPXLXZX8bvEnh0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ctCH/K0Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5F5606A324;
	Tue, 15 Dec 2026 16:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctCH/K0Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E1A1F00936;
	Tue, 15 Dec 2026 16:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351708;
	bh=Crh0+qODbkdcz2cflSfAy06ZBJcft/OrbPv/rB/dY48=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ctCH/K0YRAlQaGV1Mu05xJq0t8L18URgiE//ysb+nSbNDrzpHygp1IGj2CkctaVgj
	 URphlg794q3+3va9cdgSlljDlVF7CvZBkSlntshUJALCzNxqXyzhTFbSJPxUNPQGNA
	 Vb8rMTkq662TuDgmqNDxW5PhVFoS84jGWahFO4f9HZQ3Ntzd7k2tz6i+hFIrUe7IAr
	 3kHFSLIKFwTRJA0NCZVdAEzMTOulpIWQLBV7cysqZdDbIl9r1zvoyn6C+MjFamgUHt
	 yYfsU6Cie3HCy2VGEWwtA2WFtfPms1pybG1t+EA4A9KdYTz2L/oiaCHvIn449oDbHm
	 n48dkcRn57Dcw==
From: Christian Brauner <brauner@kernel.org>
To: Josef Bacik <josef@bacik.io>
Cc: Oleg Nesterov <oleg@redhat.com>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io>
References: <20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io>
Subject: Re: [PATCH] pidfs: don't report ppid 0 for a task being reaped
Message-Id: <20261215-blutzellen-herunter-latzhose-d9edfa7eebf4@brauner>
Date: Tue, 15 Dec 2026 17:21:46 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Fri, 11 Dec 2026 11:18:20 -0500, Josef Bacik wrote:
> On arm64 PIDFD_GET_INFO can succeed with a ppid of 0 for a task that is
> being reaped.
> 
> __change_pid() takes the task off the list of its pid and then clears
> ->thread_pid.  The ppid reads as 0 once that is NULL.  But nothing orders
> the two stores or the two loads, so pidfs_task_owns_pid() can still find
> the task on the list, and then we don't start over.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] pidfs: don't report ppid 0 for a task being reaped
      https://git.kernel.org/vfs/vfs/c/49949c2d3acc

