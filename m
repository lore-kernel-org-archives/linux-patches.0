Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868566;
	b=FlYBR2+cW/oXXsjRh2OWe/b4fnb7YIL8vryjgXqFe7HnmlOEl1c89H4ULw4dZnqP/+UO
	 T2oWWc/i9wKEz5ERNnvmP70DfvnFJz5IoS+8aTxKy5nkeqc/ZJkEPdBxKRHHpbXMtd0Bv
	 8DMtR9zi0nAvA2bLTuLGE4myOX7Za9HMFzwcaCGAF83bh83fEPujBk9S51ZMnsK+IJ+Js
	 5FGlk5DufuKNLFsVKf6BYZ7WiK+KIsmzfVO6h7ddXi5IxkuUUDPLZ1b8pEbN05IzJ87cu
	 9wqVQXMMJ/g/Prz46ONYNrxWsy2NGEmM0ODKXFGMDEpBAFGYgXmIMqmBv5aiha+6QTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cATcs97lQvsPx1seJ54h7i2lrZLM9OSn3U3wOzwiRv4=;
	b=4w/fC29PqT5qwIn7bpXVq1D8M2aURnuD803GxwylAqqMXCfUXNPKCzsj0z9uSBsR0iTg
	 /tITfNCpgilwKP6Cm3rF5BRe0yUSkx/dE7brPD9OjFsQefY0crRpED/S8VhQAHDrRrmRA
	 HP66V0TzBhqTaEaN+2yZ4YjPf33z6QhxT0zxG72KZmYJJ+DT55guQDLa99dmZyE56KQxE
	 2ALzRVy89supmyjoZU4qVOB+fVtVgJJJzVpa/JVOw+6kqRQPQxeS8ImiO9M0b97+jkv9A
	 9rogf1koo4S8zAB7dwMgN45ZatzEpEnnRuomXconUwptfk5VyWjywC3m15xwduUXgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0sV7BCr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AF8606A31A;
	Mon, 21 Dec 2026 15:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0sV7BCr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0E151F000DE;
	Mon, 21 Dec 2026 15:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868566;
	bh=cATcs97lQvsPx1seJ54h7i2lrZLM9OSn3U3wOzwiRv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b0sV7BCrbpUObHRUbBCHdff02oKeLdjX88lQVB4BpxP4Tcoq9E9p/SQbnlmG38+hi
	 Vavf0DNtaZeltLwFznKtwtmDu78+heTTns5RB5uwXjqAYqF1yMsxwJeAKyiISFaiHe
	 tTMVOCERa2yWmueoSraiZM4d04qApqbL8WwUikrs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Emfox Zhou <emfox@debian.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 048/359] hwmon: (core) Only set show/store callbacks when permissions allow
Date: Mon, 21 Dec 2026 16:49:08 +0100
Message-ID: <20261221155107.128991739@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

commit b52d535e548a87ccb0fe8e3c263c22d6e6b41570 upstream.

When generating sysfs attributes in hwmon_genattr(), the hwmon core
unconditionally assigns both dattr->show_const and dattr->store_const
regardless of the file mode returned by hwmon_is_visible().

Sysfs and kernfs do not prevent privileged userspace from broadening
attribute permissions via chmod (e.g., "chmod 0644" on a read-only
attribute or "chmod 0444" on a write-only attribute). Because
dev_sysfs_ops always provides both dev_attr_show() and dev_attr_store(),
opening a chmod-broadened attribute succeeds, and subsequent reads or
writes invoke hwmon_attr_show(), hwmon_attr_show_string(), or
hwmon_attr_store(). This passes unexpected operations to drivers that do
not expect reads on write-only attributes or writes on read-only
attributes, and causes a NULL pointer dereference if the driver does not
implement the corresponding ops->read, ops->read_string, or ops->write
callback.

Only populate dattr->show_const when read permissions (mode & 0444) are
set and dattr->store_const when write permissions (mode & 0222) are set.
Because hattr is zero-allocated, unsupported callbacks remain NULL, so
dev_attr_show() and dev_attr_store() reject such accesses with -EIO
without invoking hwmon callbacks, matching the behavior of standard
DEVICE_ATTR_RO/WO attributes.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/sashiko-outbox-266975@kernel.org/
Fixes: d560168b5d0f ("hwmon: (core) New hwmon registration API")
Cc: stable@vger.kernel.org
Cc: Emfox Zhou <emfox@debian.org>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/hwmon.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -560,8 +560,10 @@ static const struct attribute *hwmon_gen
 	hattr->ops = ops;
 
 	dattr = &hattr->dev_attr;
-	dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
-	dattr->store_const = hwmon_attr_store;
+	if (mode & 0444)
+		dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
+	if (mode & 0222)
+		dattr->store_const = hwmon_attr_store;
 
 	a = &dattr->attr;
 	sysfs_attr_init(a);


