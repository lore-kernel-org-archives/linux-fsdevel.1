Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113568;
	b=2ee2t5HR64ff7oqHaG9UwGehYlMErm+EIfLrk+fy/cMJeyolyXWP5e/1WckWnAtvOwLG
	 qFC3N5QSVROoJBWJXXihYSWvKAfS2c5yGvJT0HySKpUxbg0ZB0UJc/gjKCRxOS1GnBpr8
	 Woah6LewLQOFp6LjznXeFMPcHDTP1X3+HwQ6+GmxSvjFfGRCvjv62Mj0Z+NybWguK/YdV
	 aplpp24udQFWG5vlyWvtARmcPExv+7k0T04mF40vMhxE90HEDgHmYUzGBjkTuYEF7C3UC
	 Bw/80k62XOZxxH5wRFnXY62bMk1gQqmYuE87S+S/lzTeCwl5OA8Bv85+SfZMH0h0d/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113568;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3/1fRb7CVlEhL5WDEoqNrMjpwzyb3cht0rr/xTj/HGc=;
	b=m/pSc2mE/F+aSgfq4xhKKRr+7g/4LWLXf5BhENjA4E/IBXfIeK3myGfqowbWxvqWiEgf
	 8RfcDQ25eJOqkv8N1NP6maxvEqYhcEh94ELdaF0ESZKLo6fSQj8JmAmeeHV7PefA+2KIL
	 R7Zzx5H04/DK/6z32ycYi+JNQdCT00QTReG14RM5bETreneEzjX4xrfIX+edHmQYjW6V/
	 sCMX57/CtgZGCFu6fJuTnY9NN8CH0tAxVdXlLaXvVFDcLpQFLzLbhcqtPK7vEoB5T/T3F
	 1FTTHP65SVmVkdvPyGCF4/C+Xih7gehi9LEwBIxztYRWAANbP9PJMqghEkwOjI0VAWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="TBTWenQ/";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BCF2606A321;
	Thu, 24 Dec 2026 11:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCF2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=TBTWenQ/
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 0FFA6C935A; Thu, 24 Dec 2026 20:59:26 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798113566;
	bh=3/1fRb7CVlEhL5WDEoqNrMjpwzyb3cht0rr/xTj/HGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TBTWenQ/QLdRQ5pNjbvPyrzYpsWSOJTiWAXWuXAskIMtMP8XEBmMHqBSaabuKkHRM
	 4wuHW2vA+RkXV3tpYCLZO5yuiWtsz++370KxwS3yhvMFTCdjLghC9uVrwC/XRukpLH
	 cXhcXPHAIIFbO0u1nM8JDET1/pZXDSIGV7nvcp3oh23/6j50aX2wugV4dz85Zxvo1d
	 Rb5gFUwmBZXgOXPvcm2TZgxrK8RmCNyyuX6svUJT5jgcpIWyDFKR5jp4iJSX6kGUvk
	 8QyqMYCGy8CiPcJtUS1QQdsdR0six8RXNMR9c92aDvrK+l5i7vLeOnjIqD9S1D8yWr
	 BymCsqKyq4oIA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: FantasyKX <fantasykx10@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    Richard Varone <rich.varone271@gmail.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH v2 2/2] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Date: Thu, 24 Dec 2026 20:59:24 +0900
Message-ID: <20261224-ntfs3-03-re-fantasykx@snowrabbit.org>
In-Reply-To: <8d5d1997-17ed-4a21-87ce-df5f1f9f9bc0@gmail.com>
References: <20261223-ntfs3-03-0-v2@snowrabbit.org> <20261223-ntfs3-03-2-v2@snowrabbit.org> <8d5d1997-17ed-4a21-87ce-df5f1f9f9bc0@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi FantasyKX,

Thank you for the report, and for saving the records before the repair.
I had only seen this in my own tests, so it helps to know that it
happens in normal use, and that it can end with a volume that does not
mount.

Your three records have the same state: evcn is -1, the sizes are zero,
and the old run is still there. The patch clears that run when the file
is truncated. It does not repair files that are already in this state,
so chkdsk was the right way for those.

What you posted shows it well, so I do not need the full dumps.

Showta
