Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810120;
	b=Dio0+AqQk+SYyCEly2PzW2NJNDjpkHe8RzmLHWbfbiAVvVYftlXPsAMpWUNIX5cws04h
	 bJSTp/LDscM5LhHmUW65l+aIBe6hueHM8QHQp6DQZppJCqrQUD8opa99l/ZcpE/pkX2Pr
	 oUetByZlb3KF3K2j6xeIelcLiZCOSf/yX5bokaG2kJ49sp5FYxP3yi8t5EDRfJFYE5vZN
	 eQKJzKCKUsedP12EXWBylQOncuqu27How3XCZvz5wNaHQfJ4gWaWpAJwpP5ZHT8JPAzhW
	 Qyaeoa+hiE/JbOA1us2J+vsgr2TO+vUXKsMJh31r7anwdQJA2puibtJgU4pB4sxDiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810120;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=ObJ+AdnmzE9iIxudkDLB6DuEkjz82Nyn65criZWC9WYFu9wOGD1dMy4ki6LiUfspqoBP
	 Ayw5yHla/hPM7Cu4yM4V6h8toapwFo+vEdrG8stXEVrSJUkBsqxlfJNrMa2zQ4tu3Sy7e
	 2tPld/BFT+g9Ux5LNGILSmQ4p/DMN79V5Rf2/YoXrb0n4wqbBg+8pj2r4/0XfPrNEVPfS
	 IJo3H8RZTOVUP7b18NQePY5vLT6rbxqUIQlNvBJZn8UvrJgzsEPlsUe31mqnX47B2eLRb
	 IczU+s97FETBHage77n07tJkAmNERjqu9Scf6HVjJgeTJUwS5Jrh8RhBmLbuY3M39jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=G9aPaSiS;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D44606A334
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 09:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D44606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=G9aPaSiS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810119;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=G9aPaSiSONJ5kHfkJNGFBTdypfL9k+kmqd4lutbTn/+D1ZR9ce254S7K/glJemd8
	KVM/1awNXuQPZt+H/pxn0dWOjn9pjpfic+d2rVXn14Pyt1Elty5bSZ0V6xzaBqImcq/
	SZ2YCwroONT/NIelg0mSTZkeaaOobm0vuA9vWkD0=
From: Customer Billing <support@mslogicmx.net>
To: linux-fsdevel@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3a97cb-6e7ee596-174e-42f6-844e-e6cf5d2d3554-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:55:19 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8C
