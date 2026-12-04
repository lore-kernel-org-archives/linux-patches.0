Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381285;
	b=jf4gum/RSqQGkE7s8CnJdXVGqiu5VjgGm576coZKms1ryLirBG34tYqQoT2XkOUYxGL8
	 RESoUpYQO6hivHMA4dZNFJwb9P/XJlEC1Q2sVDKGDyxtP+JYXSkoHEtnlZ1v8TGWznRg3
	 sof6dCLOBybWc0Nl3QzK9Epe4L6puPSuCL5V9eSW9Xu3TgXIXf1Cl1POAogOayxagzIkw
	 RMVXXU6L88XyCWXu9R1RMyejmYOioYLRuzTD+RmWU9LHgYaCzx+cTwKHr5voh+Hp3VAKT
	 y1W+QcaArilHvZZ4VFZEn+nRjWr5nhv/VO5zoYBwlz9uwiASYxEv9yljc89eLmclJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wW7Y37U7dK7oE2aHYjVJpgT3AIPuyvpuudG2WFKxzjg=;
	b=rwmjlt69C/ijT++nykG9j2gqDJqrTUZNsVIPnO69CIRxppsFukjdWmA3aEAuuHfznGkC
	 mGEj7pXtYAjHlZY3FlPObNuw1Jsa9EXysNIbi9KK/TO7e7eurSb2UyGVW/HksE8mlHBFS
	 n4CoY1TUFQN4cPMXrAj7G8go2yI46QKZNb8LXEnN7HU5ii4XKv5F3g+8ginw75zVV9e+T
	 JQPwdMnoAqNTH3yqZ+NhTPt8sjz2aqGi5Gm56nw3i/2TIm4ktFL0jMqR+Ow6rDo7EdtKS
	 KyiA4oPKI2uqhBIH1u4CjQHzzA7aMFlGyXl7FCcJknA6IXzYdSpzL0cCypqNna0zoYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDquAaD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF25E606A339;
	Fri,  4 Dec 2026 10:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDquAaD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0378B1F0092C;
	Fri,  4 Dec 2026 10:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381285;
	bh=wW7Y37U7dK7oE2aHYjVJpgT3AIPuyvpuudG2WFKxzjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mDquAaD0Nwt6CnojpakavxTojux0Vo1Nco0Na4tHkCwFd1//ZVM8aQo+wQMiw/f8E
	 uDvnCP0PLD/uN/zHnVhsIPqiiaDNwelY+4/HstMCWIum70/0ymv1JguFvVxgoFPO0B
	 uNBZUFZdPeVssjP1wMl+iLiyQJvymeW5p2lxHCZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 639/742] nvme: reject invalid reconnect_delay sysfs values
Date: Fri,  4 Dec 2026 19:08:23 +0900
Message-ID: <20261204100652.067726427@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit f92fe8dea19c743eb9e4d998ae0384344dd40091 upstream.

nvme_ctrl_reconnect_delay_store() stores whatever kstrtou32() accepted
into opts->reconnect_delay without validating it.  The nvme-fabrics
option parser refuses reconnect_delay values that are zero or negative,
and the rest of the driver relies on that: nvme_ctrl_loss_tmo_store()
computes

	opts->max_reconnects = DIV_ROUND_UP(ctrl_loss_tmo,
					    opts->reconnect_delay);

Writing 0 to reconnect_delay and then a positive value to ctrl_loss_tmo
therefore divides by zero in the kernel.  In addition, a value larger
than INT_MAX is truncated to a negative int in the assignment and
silently bypasses the checks done by the fabrics parser.

Reject zero and values that do not fit into the signed int field.

Fixes: 764075fdcb2f ("nvme: expose reconnect_delay and ctrl_loss_tmo via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/sysfs.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -630,6 +630,9 @@ static ssize_t nvme_ctrl_reconnect_delay
 	if (err)
 		return err;
 
+	if (!v || v > INT_MAX)
+		return -EINVAL;
+
 	ctrl->opts->reconnect_delay = v;
 	return count;
 }


