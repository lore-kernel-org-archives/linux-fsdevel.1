Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375692;
	b=p2QZc/YvCCkk1aFdcKKlVE3+CcU2BQPVyW3zKU+SZ8V4UpgAYE0Wat4+c2//ogNfO7Da
	 7H8+P21DmiaxI3TE/sxQPi51Wex/uj1jlw67cydLUZoRnd1WON50ayQsZTDKnxvn5q5nB
	 5DlWzgeoC+AtdPvO5FBYad9Hwmg7BysvLrUMoRwFQ/e9wVCDN70zaj9qnmRfrSRow8K83
	 6FRFj8GsC5GV0mcY7nkchvlSTWdjH/aJuZ6C2Ebikpy8YObgV01UB27Mx5eYUiMJhrs1U
	 U9wwNpIQ1QUGUrK/26F0+NHcU8TveIwXI/meAYPgy81lf8eIJ34sPasUrjubrx0u43A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375692;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=fjZ2X2iRzVG9qmzYB30jf+2+5mGN6nP1yOb4gqkRKTA=;
	b=lcWdj0hJzwCULkHRJwyMfoYuKRYDNov1C07w5XWdCnun4mQfzT1+CE64//iabciPzewv
	 yNCwqfGJ6S3sR3XLVzJIsta8l95sWJqAmDelBjdHDSYZNb09hw6mYlzwadtA9wXNPZiUG
	 21AVOh9/MZ+EAc7ZiE6J7RsNzA34otwX/9YigbsjW2jXVzVqJjwNnSm2kgmzqIzgH2ghz
	 GAXUuba4tkqHyHRSpUSFV2XIv1wFZrWsZg4sZ/24eggjkjG5fefVnel89TUedWAEagTdx
	 /PZauVnYNwiQof9Tj1M2xBr3hbuN9kLHnZhC+Z5a+o72jMnRn+l0SVFshxN8kQZcgxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCUBzgqQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DB8606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 23:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCUBzgqQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60041F01567;
	Tue, 15 Dec 2026 23:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375692;
	bh=fjZ2X2iRzVG9qmzYB30jf+2+5mGN6nP1yOb4gqkRKTA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mCUBzgqQSirIqsBulQX4SysHBsP91Vj2098xqwFfXd6QGS/yJ8VT8J87gxAHbu9YQ
	 7rYgFkEY2DuYiwqAhP1Gqjb21uCBXVy7cTndDb67KoyzDIlsipldMi4X1CIXzDTJrl
	 5Ykq6ins/y/Be0WFxv1321ye6MRsIowTl6YtygDDJocwEr/WStyIrL/a2VPyi8aqxv
	 PGOa5M0S2GMGc7olzrUb82RHfZmBZYW7sIQYQb9LmnwtdwuIvlBCVgs334GrQK/CXy
	 plVGDTted571+RZhWmL8ednIMI4ePrmHQtAv1LGzgdZO05bsTWv98uXAn3XPX60nAO
	 /B8WS7QupNlZg==
From: Christian Brauner <brauner@kernel.org>
To: Tejun Heo <tj@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>
In-Reply-To: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>
References: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>
Subject: Re: [PATCH] kernfs: fix a race on the count of mmapped files
Message-Id: <20261216-kakerlaken-zahlung-synonym-e0c0792cc54b@brauner>
Date: Wed, 16 Dec 2026 00:01:28 +0100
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
X-Mailer: b4 0.17-dev-61706

On Thu, 10 Dec 2026 21:23:13 -0800, Andrew Morton wrote:
> kernfs can leave a file mapped after the file has been removed.  A
> process which has mmapped a sysfs binary attribute keeps access to the
> memory behind it after the driver has removed the attribute, where it
> should get SIGBUS.  The same race can also fire the WARN_ON_ONCE() at
> the end of kernfs_drain_open_files().
> 
> It is unlikely to be hit: two processes have to mmap or close the same
> file at the same moment, and the window is a few instructions wide.  I
> know of no report from the field.  KCSAN reports the race.  With a delay
> added in the window, the mapping stayed readable after removal in 20
> attempts out of 20, and the other ordering fired the WARN_ON_ONCE().
> With this patch the same tests get SIGBUS and no warning.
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

[1/1] kernfs: fix a race on the count of mmapped files
      https://git.kernel.org/vfs/vfs/c/e6240ff12e2f

