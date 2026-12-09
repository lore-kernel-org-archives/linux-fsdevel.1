Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848988;
	b=TE7rFcgSx97GIsmQuYGjQXOdSnKlGGpFvbts7Au9UIbztd4M3pb2SMmrV8VGXlOMaCO9
	 lVHrgZNnvZY0PeTGehV+yUB9cn8Zrde925QwdAMFs1jHYuvfCjtgai9AgC8kfiyWav586
	 pAnYdr9tHKgwyuVXmf/Sm7M8PdvITN3xPbSkHQpGers2wrrG8SuE+LorOlmMmbjoxbpYd
	 JW/4S9TExXyJcW1XyzMaliJxhPLHsUwjgJ0HRAbRq/oXIZHGH2MuNHfgl9jNdls4LqTFw
	 5m789VUy7bi7ZkwYaSJ674RWX7V/A1up/5637VV4ecUtMrNyc89XzSv7XCZ7MlOFErg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848988;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o5IaT9wQg1YBb/SprLLpJ3llL2NkPb7+tAwKwsp36Zo=;
	b=bvXpPav8TuLa/fE6kpDrK+faSlkG/lxljkVRvILq7gCf1m4OIqZ2yULORdPaLZaKSelr
	 hnOXJOfUWow9mya+aEEDZAMEvTns/n4uC31d67+A+7nTigKiJV02pcQayaEJ3FYJgYDuQ
	 mqiArfzBysyizMDsTUCLlHzKDMIjkBvEFZI0x0ky6nuLB9lTkFpAEffI4dXS5IfRwJ9G7
	 ED735+NFZk7U6NttKE+ugF9vSDGM972HkbrQNoYrsUOAmPe9xrrrMqjCHXYsQIePLX4of
	 NacEZ2oyRzNZnPKUj9ARNTxNi3Bq6Wy0XBZBYTVA0HkKb7JBLYm21IiZLRHsV2B5/+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlb4qf7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2AE606A31A;
	Wed,  9 Dec 2026 20:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlb4qf7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5DC91F00A10;
	Wed,  9 Dec 2026 20:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848988;
	bh=o5IaT9wQg1YBb/SprLLpJ3llL2NkPb7+tAwKwsp36Zo=;
	h=From:Subject:Date:To:Cc;
	b=nlb4qf7Bf/nP4VLlkCqmWRS+alEns+CJJLG/pkn398qw6HfDH561VIjfUWNyq7yja
	 uwSzM8XpxzoZWzE5VJ6M69yiNZUfynKzEUx2G7g8uENyxxR+pYYSwhrePADNWvp7Ct
	 aZxk1EX2WMZUkVIKNr6uGCte6VxvFB72vjOUXTirjeVZfu2aTAQk3vWbcatTcdY1GQ
	 TKCHGGdpSFljA+mf3YksGwHF7FYraB+gILO3CpeCIKJ3nodOLRNOn7mFzKKLLbDPOO
	 lb5t8JpiakN5Q7wo+x05VtJZMicJ1MpWjPkpYXMWfyZh2PnfgAMBcERmxXRi6T+mtc
	 VfADGUHGNKfCg==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/3] pipe: fix a bunch of watch queue bugs
Date: Wed, 09 Dec 2026 21:42:50 +0100
Message-Id: <20261209-work-pipe-watch-poll-v1-0-2055426633e0@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw7CMAxF0a1UHuMo6QAJtoIY5OMSQ5VESaFIV
 fdOXIbXej4bNKpMDa7DBpU+3DinHuY0gI82PQg59IZRj2cz6guuub6wcCFc7eIjljzPaCgEPzl
 HRlvor6XSxN+Dvd3/3d7uSX4RSxbONkJXbfJRTqIqUdWhKlGVbGDff1PmnSSkAAAA
X-Change-ID: 20261209-work-pipe-watch-poll-1eddcfbbe10a
To: linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 David Howells <dhowells@redhat.com>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=837; i=brauner@kernel.org;
 h=from:subject:message-id; bh=gXIEFj48s2vgOlPbC2dw1o12P4JRuFvYACQDKeltGQE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGb1SWPUDR2awjIj02vKtTTEn2N6JvT8GzrLhd
 8S/nqphA3mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxm9UgAKCRCOsFbVPuyx
 LYssEAC/9eb5jYsEZ7DLQbm20JPMG2kd1qnSzBzw7I4xTtAVf7UozmgnCQY5WcBvNy1DgyCYCHL
 28k4HI56nM9rdr02LM7s1ebcQIAXCCgdg+mf7t/Q6StjZyErkSLy8A/YC06gg+CRaYt4zQmaBTX
 8JQqiyeB/rVr/laV4g0AE9vKn5jAFtdHg0PRZqSoQMQ89vgSlner4ah3+wYUrC5zhYJc5zuCSXY
 9Nermkc5i7f1dkyS7NU0tw1N4MNQqDR3yx1SqDGuhvGHwhdPdvbfE9Q8siLj589c3vtKYsf2E6R
 Rhvf87AbxzLj0aExCSBeMZ0PIARljdm/1xkBkoI1fzEDTAiclZ2EyHeNHWLkhy9beMulCu/efnv
 mc93jPnI/kveL6dV/bcZeSdmw0ZRlWXIDVEalgcJSSQpKQy5hdtiG+lK1mtM6/n6GwaVXefqahX
 wWlwlf6T3L2R55ypaGD3vIefqcPmqSIHoEdgJQ5SASALGfG58aintT0kjTfRyD8Li6vgmp+SLt2
 U/SCKvTRDoozp9Mg5HPtV+pBdxOzlEItlvYJ8BjPvv2B3hekkrOC7ANn8CBAmCQRTkHT++GhNZr
 zIcldLZMjbipX4h8Gqin1+reQD/5r8vE8I8D+EJLvH2Qn814i22n0RpZZZbSCjZSGFLY4KqvEPS
 LeIqi8Ti7R6Ek8Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

This fixes various watch queue bugs that fell out of other related work.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (3):
      pipe: report a pending loss notification as readable
      pipe: handle the watch queue ioctls for compat tasks
      selftests/pipe: test waiting for a loss notification

 fs/pipe.c                                       |  35 ++-
 tools/testing/selftests/pipe/.gitignore         |   1 +
 tools/testing/selftests/pipe/Makefile           |   4 +-
 tools/testing/selftests/pipe/config             |   3 +
 tools/testing/selftests/pipe/watch_queue_test.c | 317 ++++++++++++++++++++++++
 5 files changed, 355 insertions(+), 5 deletions(-)
---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261209-work-pipe-watch-poll-1eddcfbbe10a

