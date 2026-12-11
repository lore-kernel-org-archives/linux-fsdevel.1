Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006302;
	b=dxcifXvK5YwMZOFSnNi9cCaKxvq90YH6zgbDYNQG2Vl3OB83zLdb+uwJnyTRITzfGeOq
	 Yg7Kvc/fhdRmAps0LLTuq24fa8LkE/vod2yUvZL6wrDf1Tj/Yb/qEPFjs6EoGj4CpRbHo
	 RAMOsND0i6ZRRiwNV+sfpuXsvKCp3yUF9SkZcV/U0a+HSJIuk+WrATuSWOL2lRWXF/Pt5
	 WoJpzZP5aYsUD9X4UTD4fi63k7h15Wbm+OD0rh8MGGz5mBGmRr3uhbNHL+OfxJa3WKADe
	 mfNLV/GyUfdQri+DdOZj3OZ4YHOnUFRz37oMOsMuzzTFqvmcM1CX3hloFa92x6YJjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=tqp80lfP1Kyqx21y7Xc/JevdrPFtit9yphqwJBD/FMU=;
	b=5Bulwnbne31b3pUeQZ9KeIzK7qJ5H34okW6tpbk24hKuItt2NOu8gCElrR7K9Iz8ETRh
	 4pKAOhqc4CXKc1hvZ6KpT9qqD8ruUxZQjNle3dQjONk14iB0l5Yw544+A8XOhQ+44ijxS
	 3lOvx0T9jRfAybEzc8Z+LbmYXNwMvA0d66KM6o31SouLcjm/xb6gDqa0jYuMLADaDlCq5
	 fVsS3gsDLyQ0DjjRXPLYEe7sxA8rPDROgmDoN/SQzoK7h81MBYQugXRdPWMbxS4rd/7qv
	 TeaWNKUn/bBbC5q1x+Tsxogqz1C5geGwCzI4hbk0cZkEEULG9tM0+kjtWidt/EB3uMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQtUMiPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE82606A31A;
	Fri, 11 Dec 2026 16:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQtUMiPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58FC51F01562;
	Fri, 11 Dec 2026 16:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006302;
	bh=tqp80lfP1Kyqx21y7Xc/JevdrPFtit9yphqwJBD/FMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQtUMiPheLmPdHQtSiJANThIRbYoTT+EBP5fMBx6UEwwVPlRXZmGaPAvTlWtxmhAw
	 CXQRYlrMb3GpFpNy3cGVpcmadr97jYhSC2TY3sIJXy+HxgtD1IZ7A9GaBEMo9yxBHX
	 3BSWHbwQZKMQAmRWICEy6Bmv/LwB7Bt7QL1EKbQQc86xSx5LylZhexPyPV+u2YeqiW
	 Yok+ooDTte8w6SF0jiS+Q00kcddEQmbpfHjrT4DVcJpE06xuOgZNc4Llfn0Ou5eUc9
	 9ZQYE9eD8Dv6XUMyYzGcm35VehFtolLbVQiFLegpoXSkGD41/r12FS8KxboGmN8EG6
	 bPnFOKBStaGgQ==
From: Christian Brauner <brauner@kernel.org>
To: Shuah Khan <shuah@kernel.org>,
	David Carlier <devnexen@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Josh Triplett <josh@joshtriplett.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] pidfd: add PIDFD_GETFD_NO_SELF
Date: Fri, 11 Dec 2026 17:24:47 +0100
Message-ID: <20261211-umfahren-einpacken-mondgestein-dbaa7158e29c@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129212732.805592-1-devnexen@gmail.com>
References: <20261129212732.805592-1-devnexen@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1678; i=brauner@kernel.org; h=from:subject:message-id; bh=5QcOhlM+JeoLZEjsh82prgSHlp4FJVK9wWvlcZDmr/o=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrHCPTJDYNxirAVo9naKhih30jsxcX3mflTaqLJ G9LP3/WNLOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxwj0wAKCRCOsFbVPuyx LYuDEAC4q1W0vD+fcfYsT3cQzvcwifwvpesj9YR7eUcFDT5VcheckWBY2jmo5p6BRrgwVE4askj YvLlJSKoygTxu4NmBuLbr+E38W6aI6Yh0lAaNkKUkBx/vb7nRXbI8FV/+SFdmRhDVsJHwZzwFph 9bCDPYKsiRIpoFG6J6hQLuzCbdt9Jk+mC2kmAhvnJpv61KUl44R0qj/JvcCg8OhAdTVDHCavAhP 7Y+EfDIGES9yZCr806wZvQeaFybRSJhbtBf/b++FhBm7IKjdnf6wy80A0Epe+kfQXN+FGSn41dy sDUOl/8ZfjqaG8N5MUxj+BmP5zE83P2ug416fBssH5WuxFOd3rjDXguEkWX2GSN/7U0J3qKpWok YwYGLSWexm5YBxXcxhNbDe4OmqgQxiD/yn9bBDkk1hp0mUNnaDpBolKMOwzWKhp/44HRvtJBQU4 wqtROT8IYDgkYkAosxfalbZvmuHAPAWkk5+kFzOZeWtazl3pDhFbIuFSTbfTR5AOUndWrx9P3yM nO4MDbR5sPaVMwVTBzz22Ir5Yc9CS1jxte2x4z5ESQUmP6VX6bW5RLionuuJl1tFBIVzc3opoyp 9OLG1MdEyA4aLgOtHFIoaTaYc+peENfBqBNPGDjUFONxGXvG9Z3IzZTT2YBOJty3bx4o243GCp0 bE8z1o1LoY
 EqeDg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Sun, 29 Nov 2026 21:27:30 +0000, David Carlier wrote:
> pidfd_getfd() on a task that shares the caller's fd table duplicates one
> of the caller's own descriptors. This is the only case that forces a
> pidfd_getfd() wrapper in the Rust standard library to be unsafe [1].
> 
> Add PIDFD_GETFD_NO_SELF, which makes pidfd_getfd() fail with ELOOP when
> the target shares the caller's fd table: the caller, its threads, or a
> CLONE_FILES task that has not unshared. The check is on the fd table
> rather than the thread group. A tgid comparison in userspace misses
> CLONE_FILES, and kcmp(KCMP_FILES) depends on CONFIG_KCMP.
> 
> [...]

So I've renamed it to PIDFD_GETFD_NO_SHARED_FILES. A CLONE_FILES task
isn't really "self".

ELOOP is fine. Applied to vfs-7.5.pidfd, thanks!

---

Applied to the vfs-7.5.pidfd branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.pidfd branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.pidfd

[1/2] pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
      https://git.kernel.org/vfs/vfs/c/09d8dbd9bd1b
[2/2] selftests/pidfd: test PIDFD_GETFD_NO_SELF
      https://git.kernel.org/vfs/vfs/c/6be1ddfb5fc3
