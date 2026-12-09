Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809536;
	b=yYjSx8eNdQqXi4CJT+yzO5BkbiAf5psEtS8WWw1kFwsFuAErW+qNWWduCHi+Ho1FCNd4
	 YlzbEHOBanuF1uiJc8yCJ1GLchiWgVKlRkhk2HomkNDKIk6kAtUBXb5FG4MvBxKi3rGrM
	 Ox/c+Uz9OydtmtWA9Qc9HLhGlnjRN2OnEzTFHZ91rDZ9++vE829VCrS9q1JtCET8kgnZb
	 SfqlkxR80fFfqtFu9fZDWGY7f/FTpnuB5aRWi0aafkErDShlCFcKCJmBtIwYgcqpYQZwn
	 5f7qY2zynUyvEtrOnYEsMOd2MroXJoBr5R9FEeUBszs0WXgl6NUdWSFqmod3uxWFMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809536;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=CGMkaPTd0DEPO7qkgnhNCzYAI3WfU+MYCvCcJWSjq6Y=;
	b=xPU71/xcPFIkW/+QbRmI+tOBKFh7ssLgKNLZYZm8OUWfMcgfMIrMsPz4dXhIoYHe4LBK
	 NHTucdMgt3znvcFcVCOvSy5LlHipyWPm5m5i7F/20U2Jb73xIjZQRlQMmxlRxvS9bEr+l
	 R6/SRfYHELs1lcpW1Q95d38RT+d1/T/McwULV11lmig/yVt+Yh68En2NEZHQQgijkKIxw
	 kqZufzuJKlk7vG5u6xN4326AiVXjwoWzTxhJcJzKGgDs7r0QszQnNeNTuYkP111+5kACI
	 HEahwHJUapUnxw0p7YS2lNLBrvAzUrjM21mvl96PW89n/mhcMpicPv6HsMIbh3cNRQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jCy+Y7mS;
	arc=none smtp.remote-ip=54.240.8.57
Received: from a8-57.smtp-out.amazonses.com (a8-57.smtp-out.amazonses.com [54.240.8.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9ADE606A32D
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 09:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9ADE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jCy+Y7mS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809534;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CGMkaPTd0DEPO7qkgnhNCzYAI3WfU+MYCvCcJWSjq6Y=;
	b=jCy+Y7mSqZLOy8tKjl+ATSfwh3TihsY8ciW6NQxbOaPY/mYuXX3U7so9Gti1AN+W
	1quhUHdxV3eWJCxl9zmFvgHWV8VJMp007x1Se2S8Ng3egFBBVv2H6khX4LgLPMmr9Ad
	tnP69HWruJggtgl3oUhWfIXCD9xBHSexvNCZ1JZo=
From: Customer Billing <support@mslogicmx.net>
To: patches@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a31ad26-ffa0d19f-df45-48af-bec4-528f300fb17c-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:45:34 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.57

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8D
