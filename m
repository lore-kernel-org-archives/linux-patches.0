Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434958;
	b=m1IdJgv/LD01QligJXwldgB7vb+to6T26HMCuofeZAP05C6ywyi9s7nuHe3XqEMuxBx7
	 KTskIZhGvdZv1QNIgF87odt92OHe71nkDy8wIIhfF7RE8pWS9AMKfB/3EHpjI5jGlg65q
	 YwNNs9V1XKz14io/l3qAsJ4qFhkYkCYxoVfrtgzBh+ERUKTgWGoAZY5twDIbzicSumOAU
	 myf8+UkVjMFkHK/Fo8iQNXP3q6V1zNPPNaP37j7ZrYyqZa3mRPIJQhokvuyzrtMWn2M//
	 9ZzC+iPM9ncuA/BCjEl0H2ihf2SnpfKeuHQcGvHRcoc9Al0Nd7Ho5oYbAe0UFFc85AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LPZ/L3vJ9JCVwDv3p9y5TtPXlo4QgZxsu6sbFngaE4g=;
	b=ONg355W+PiWFbhEqVs5d3pJFNOmy6oi1cQU7j3hiAuDXvwnHPaGLNjJCoOWFtzArY35h
	 7edVJcHOckTZRPY7YD+s1/ZpxbBGAaOD4ll2XF6KdxZJxZo6G4bY+y7lQHwH6vrkxMNIp
	 0EIh4ul3sNaOUllxomKCJxIr3RMLDjS6jjT7VhjVJipk+rG8O68GgBZLhMuDD+ADUrTOC
	 Fb7s7groKzxNXGGtCPTnqBRtIndxnpuc8jyY2j/4GsD4kS7ctB9aw9mT3PoHJQXqprK+0
	 Apq168gB5lOfddKrVyEtOWXD3HMZ3ebhIagSmDXusi4siD7LCUAjpXpIzM2sJB36RDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U14zObB8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C4F606A327;
	Wed, 16 Dec 2026 15:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U14zObB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B761F01566;
	Wed, 16 Dec 2026 15:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434958;
	bh=LPZ/L3vJ9JCVwDv3p9y5TtPXlo4QgZxsu6sbFngaE4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U14zObB8iritfUXJcXfu7IX5+8o54YAUsH/Uhuuv6fs7PNZKbnKAu6vskW9338u3H
	 qssSLbvvYV5i7lsJRY7WaV2B+HvwVr7LmkT+391KpUY2AYlTSCrGpeDPjT986p19Nx
	 lJig58dpf9dUpzqNiIzKv6ZWR+8ulWRjCJYRS8zQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0528/1124] hwmon: (it87) Lock the device while reading the temperature sensor type
Date: Wed, 16 Dec 2026 15:44:29 +0100
Message-ID: <20261216145355.710489490@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Praneeth Balasubramanian <praneethb2002@gmail.com>

commit ba608a1c473ef0b0704b9b4ac582217f9e2299b5 upstream.

show_temp_type() calls it87_update_device() and then get_temp_type().
it87_update_device() drops data->update_lock before it returns. Since
commit 6593eac89920 ("hwmon: (it87) Add support to detect sensor type
AMDTSI"), get_temp_type() no longer uses the cached register values but
reads IT87_REG_IFSEL, IT87_REG_TEMP_ENABLE and IT87_REG_TEMP_EXTRA from
the chip. These reads therefore run without update_lock and with SMBus
access enabled, while the comment above it87_read_value() requires both.

it87_read_value() and it87_write_value() go through one address/data
port pair. If a read of tempN_type races with a sysfs store that holds
the lock, for example set_temp_type(), the address write of one side can
land between the address and data accesses of the other. The store can
then write its value to a different register, or the read returns the
wrong register.

Take the lock with it87_lock() around get_temp_type(), as
set_temp_type() does. get_temp_type() uses none of the cached values, so
also replace it87_update_device() with dev_get_drvdata(), again as
set_temp_type() does. This avoids taking update_lock twice and an unused
refresh of the cached registers.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 6593eac89920 ("hwmon: (it87) Add support to detect sensor type AMDTSI")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
Link: https://patch.msgid.link/20261204205016.1788907-1-praneethb2002@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/it87.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -1229,12 +1229,16 @@ static ssize_t show_temp_type(struct dev
 			      char *buf)
 {
 	struct sensor_device_attribute *sensor_attr = to_sensor_dev_attr(attr);
-	struct it87_data *data = it87_update_device(dev);
+	struct it87_data *data = dev_get_drvdata(dev);
+	int type, err;
 
-	if (IS_ERR(data))
-		return PTR_ERR(data);
+	err = it87_lock(data);
+	if (err)
+		return err;
+	type = get_temp_type(data, sensor_attr->index);
+	it87_unlock(data);
 
-	return sprintf(buf, "%d\n", get_temp_type(data, sensor_attr->index));
+	return sprintf(buf, "%d\n", type);
 }
 
 static ssize_t set_temp_type(struct device *dev, struct device_attribute *attr,


